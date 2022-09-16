From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation Fault in webkitgtk-2.36.5 build for 22.05
Date: Fri, 16 Sep 2022 21:29:33 +0000
Message-ID: <185695.c1249833913@nixpkgs.nixlore.dev>
In-Reply-To: <185695@nixpkgs.nixlore.dev>
References: <185695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185695#issuecomment-1249833913
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on https://github.com/NixOS/nixpkgs/commit/5fb3a179605141bfa4c9c423f9b1c33658b059c8 because I have not been able to build any commits after that, however I'm trying to build the latest commit.

`NIX_PATH=/home/andrew/.nix-defexpr/channels:/etc/nixos:nixos-config=/etc/nixos/configuration.nix:nixpkgs=/etc/nixos/nixpkgs`

```
/etc/nixos/nixpkgs $ git log --branches -1 --pretty=format:"%H" | cat
178fea1414ae708a5704490f4c49ec3320be9815%
```

I am trying to build https://github.com/NixOS/nixpkgs/commit/178fea1414ae708a5704490f4c49ec3320be9815
