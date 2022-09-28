From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Wed, 28 Sep 2022 16:03:38 +0000
Message-ID: <191769.c1261128915@nixpkgs.nixlore.dev>
In-Reply-To: <191769@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769#issuecomment-1261128915
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the new melpa fetchers be backported to nixos-22.05? I'm pretty sure it would unbreak emacs-overlay for me. This is what I'm getting when I try to update emacs with my packages:

```
error: attribute 'sourcehut' missing for call to 'getAttr'

       at /nix/store/4381sdcm40wvdh7hslc8jjrnjn4b022l-source/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix:10:33:

            9|                         , commit
           10|                         , ...}: {
             |                                 ^
           11|       github = self.callPackage ({ fetchFromGitHub }:
(use '--show-trace' to show detailed location information)
```
