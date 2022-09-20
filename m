From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Tue, 20 Sep 2022 08:26:28 +0000
Message-ID: <191769.rc975040776@nixpkgs.nixlore.dev>
In-Reply-To: <191769.rc974836085@nixpkgs.nixlore.dev>
References: <191769@nixpkgs.nixlore.dev> <191769.rc974836085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769#discussion_r975040776
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
> @@ -45,6 +45,18 @@ let
>            inherit sha256 url;
>          }
>        ) {};
> +      sourcehut = self.callPackage ({ fetchzip }:

> Was this script-generated?

No, i added it manually.

> Also, is it compatible with the generator scripts update-*?

compatible how? the update-* scripts don't touch libgenerated.nix?
