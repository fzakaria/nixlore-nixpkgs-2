From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.82 -> 2.83
Date: Tue, 19 Jan 2021 14:51:00 +0000
Message-ID: <109968.rc560232817@nixpkgs.nixlore.dev>
In-Reply-To: <109968.patch.cecd2c83626a@nixpkgs.nixlore.dev>
References: <109968@nixpkgs.nixlore.dev> <109968.patch.cecd2c83626a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109968#discussion_r560232817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -12,11 +12,11 @@ let
>    ]);
>  in
>  stdenv.mkDerivation rec {
> -  name = "dnsmasq-2.82";
> +  name = "dnsmasq-2.83";

Maybe we should split this into pname version.
