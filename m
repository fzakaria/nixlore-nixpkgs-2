From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: allow modSha256
Date: Mon, 27 Jul 2020 14:05:23 +0000
Message-ID: <93624.rc460914671@nixpkgs.nixlore.dev>
In-Reply-To: <93624.patch.67eecd42452f@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev> <93624.patch.67eecd42452f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624#discussion_r460914671
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -21,6 +21,8 @@
>  # Whether to delete the vendor folder supplied with the source.
>  , deleteVendor ? false
>  
> +, modvendorCopy ? false

Can you mention this in `doc/languages-frameworks/go.xml`?
