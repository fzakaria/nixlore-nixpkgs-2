From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.3.3 -> 1.3.4
Date: Wed, 10 Feb 2021 07:06:33 +0000
Message-ID: <112619.c776495256@nixpkgs.nixlore.dev>
In-Reply-To: <112619@nixpkgs.nixlore.dev>
References: <112619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112619#issuecomment-776495256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112619` at 3ec826f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- ioquake3 <https://gist.github.com/69188d1af21c81358c2dbbf89e65726a>
- mumble <https://gist.github.com/683a950d4f4d3e24ac1beef114623118>
- mumble_overlay <https://gist.github.com/1e18025e0efe47cadff90d13f038ae35>
- murmur <https://gist.github.com/5f35b04095face5b1ed16829b3f7b5d0>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/networking/mumble/default.nix:25:5:
```
   |
25 |     patches = (source.patches or [])
   |     ^
```
