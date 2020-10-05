From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devilutionx fails to build on master and release-20.09
Date: Mon, 05 Oct 2020 16:35:01 +0000
Message-ID: <98242.c703746597@nixpkgs.nixlore.dev>
In-Reply-To: <98242@nixpkgs.nixlore.dev>
References: <98242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98242#issuecomment-703746597
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disregard this comment.

------------------

If we want to have a fix for devilutionx, AFAIK we can:
a) propose an upstream PR and wait for it being accepted and merged. In this case, a snapshot version of the project would be used (they release rarely now).
b) fix the static build of devilutionx  on my forked branch and use it as a source in nixpkgs. This I can do (relatively) quickly.
c) use immediately my proposed [PR](https://github.com/NixOS/nixpkgs/pull/89843) for `20.09` and then propose an upstream solution later.

Sorry I'm not very active, I have a lot of other stuff on my head right now :( But I want to fix it.
