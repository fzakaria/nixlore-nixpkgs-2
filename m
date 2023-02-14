From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.37.1 -> 1.38.1
Date: Tue, 14 Feb 2023 18:04:31 +0000
Message-ID: <216313.rc1106175771@nixpkgs.nixlore.dev>
In-Reply-To: <216313.patch.47ccc24b0afa@nixpkgs.nixlore.dev>
References: <216313@nixpkgs.nixlore.dev> <216313.patch.47ccc24b0afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216313#discussion_r1106175771
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -17,14 +17,15 @@
>  let
>    go-d-plugin = callPackage ./go.d.plugin.nix {};
>  in stdenv.mkDerivation rec {
> -  version = "1.37.1";
> +  # Don't forget to update go.d.plugin.nix as well
> +  version = "1.38.0";

1.38.1 is available https://github.com/netdata/netdata/releases/tag/v1.38.1
