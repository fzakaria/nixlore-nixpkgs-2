From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Maintain poetry2nix within nixpkgs
Date: Fri, 24 Mar 2023 02:07:33 +0000
Message-ID: <219087.c1482151659@nixpkgs.nixlore.dev>
In-Reply-To: <219087@nixpkgs.nixlore.dev>
References: <219087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219087#issuecomment-1482151659
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the project encourages vendoring through lock files which is the opposite of what a distro tries to achieve and promotes outdated and insecure dependency versions (eg cryptography)

Citation needed. There are plenty of people in the community who would prefer that packages lock their own Python dependencies.
The current crop of Python maintainers in nixpkgs has completely steamrolled anyone who opposes them so this set of people mostly keep quiet.

> potential use of IFD which is banned in nixpkgs

This is patently untrue FUD. Poetry2nix does not use IFD.

> My wish would be to remove that vendored directory. In their own repo the developers can do whatever them pleases but encouraging such a vendoring style in nixpkgs is unproductive and shouldn't get popular

This needs way more elaboration. If we're talking about unproductive approaches look no further than python-packages.nix and it's manual maintenance.

---

I'm also against moving development, but I would still like to see _more_ use of poetry2nix and similar solutions in nixpkgs, but instead we massively waste peoples time manually hacking up expressions and maintaining a set which will never be 100% mutually compatible instead of using tools that eliminate boilerplate and repetition.

Nixpkgs just isn't suited for developing these things because of workflow issues (good luck running the poetry2nix CI as a part of nixpkgs).
