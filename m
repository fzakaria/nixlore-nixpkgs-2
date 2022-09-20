From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Tue, 20 Sep 2022 02:46:52 +0000
Message-ID: <191769.rc974836795@nixpkgs.nixlore.dev>
In-Reply-To: <191769.rc974836085@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev> <191769.rc974836085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769#discussion_r974836795
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
> @@ -45,6 +45,18 @@ let
>            inherit sha256 url;
>          }
>        ) {};
> +      sourcehut = self.callPackage ({ fetchzip }:

Also, is it compatible with the generator scripts `update-*`?
