From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscontrol: 3.2.0 -> 3.3.0, add me as maintainer
Date: Thu, 17 Sep 2020 07:31:32 +0000
Message-ID: <97394.rc490030590@nixpkgs.nixlore.dev>
In-Reply-To: <97394.patch.139143cabf74@nixpkgs.nixlore.dev>
References: <97394@nixpkgs.nixlore.dev> <97394.patch.139143cabf74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97394#discussion_r490030590
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
> @@ -1,24 +1,26 @@
> [...]
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "dnscontrol";
> -  version = "3.2.0";
> +  version = "3.3.0";
>  
> -  goPackagePath = "github.com/StackExchange/dnscontrol";
> +  goModulePath = "github.com/StackExchange/dnscontrol/v3";

`goModulePath` doesn't exist and `goPackagePath` isn't needed with `buildGoModule`.
