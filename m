From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: use upstream patch to fix w/musl
Date: Mon, 21 Mar 2022 13:43:10 +0000
Message-ID: <164755.c1073913885@nixpkgs.nixlore.dev>
In-Reply-To: <164755@nixpkgs.nixlore.dev>
References: <164755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164755#issuecomment-1073913885
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I tend to put patch comments in the patch header as technically that patch is no longer 85b4e6074882d62593ae90d6683e24efccb045f0 and I fear an original author being upset that I'm presenting a botched version of the patch as theirs..

I agree, and thanks for pushing on this.  If nothing else it's confusing to find a patch claiming to be a certain commit and find out it's actually not, and /that's/ why it wasn't working as expected or whatever.  Misleading if not a little dishonest, especially with upstream author names on it (but also makes sense for attribution reasons...).  Commit signing kinda addresses this? Anyway FWIW actually 85b4e6074882d62593ae90d6683e24efccb045f0 is my commit (to a local unpublished fork for doing the cherry-pick to v0.9.1), so no worries directly about being confused as an upstream 85b4e6.  The original is the mentioned cherry-picked revision 77ac9154440bcc216fda1092fd5bb51da62ae09c .

Anyway, updated patch to reflect all this more clearly, hopefully (and now it has a new commit hash).

Look good? :smile:
