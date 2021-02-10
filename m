From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: specify provided hash as refspec in `git fetch` invocation
Date: Wed, 10 Feb 2021 20:57:24 +0000
Message-ID: <112645.c777030677@nixpkgs.nixlore.dev>
In-Reply-To: <112645@nixpkgs.nixlore.dev>
References: <112645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112645#issuecomment-777030677
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah gotcha, thanks for checking either way. I figured you might have some input since I saw you'd edited the script a bit before.

Good point about the risk that the commit might get GC'd if it's part of the repo but not pointed to by any ref, hmm...
