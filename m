From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.41.3 -> 2.42.0
Date: Wed, 01 Jun 2022 00:10:40 +0000
Message-ID: <175631.rc886222856@nixpkgs.nixlore.dev>
In-Reply-To: <175631.patch.b4f9f8b766bc@nixpkgs.nixlore.dev>
References: <175631@nixpkgs.nixlore.dev> <175631.patch.b4f9f8b766bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175631#discussion_r886222856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -2,12 +2,12 @@
>  
>  let
>    pname = "ledger-live-desktop";
> -  version = "2.41.3";
> +  version = "2.42.0";
>    name = "${pname}-${version}";

This should be converted to pname+version only to fix the output with nix search
