From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jackline:_2020-04-24_=E2=86=92_2020-09-03?=
Date: Sat, 05 Sep 2020 11:16:56 +0000
Message-ID: <97122.c687593760@nixpkgs.nixlore.dev>
In-Reply-To: <97122@nixpkgs.nixlore.dev>
References: <97122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97122#issuecomment-687593760
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment 4.08 is the only version `jackline` will work in `nixpkgs` (until we package the community maintained `camlp4` for 4.09, 4.10, 4.11, …). On the other hand `jackline`, having no stable releases, generally should be built with the latest library versions (almost all of them are pinned to their latest versions currently).

So I suppose as soon as we have `camlp4` for `ocaml` >= 4.09, `ocaml` is more likely to be overridden. What do you think?
