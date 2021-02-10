From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.3.3 -> 1.3.4
Date: Wed, 10 Feb 2021 07:09:37 +0000
Message-ID: <112619.c776496809@nixpkgs.nixlore.dev>
In-Reply-To: <112619@nixpkgs.nixlore.dev>
References: <112619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112619#issuecomment-776496809
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112619` at 3ec826f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- ioquake3 <https://gist.github.com/627cd3589c25f6fc82b4a89037a9af67>
- mumble <https://gist.github.com/cd61789b372f8d840851fb9dccc6d25e>
- mumble_overlay <https://gist.github.com/2960aef492a760b3e81d14f200e1f833>
- murmur <https://gist.github.com/e9ee4343f91e4e2086d04b25d6b5a499>
- quake3demo

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/networking/mumble/default.nix:25:5:
```
   |
25 |     patches = (source.patches or [])
   |     ^
```
