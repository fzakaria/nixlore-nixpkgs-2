From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Manual update dnsproxy to 0.43.1
Date: Thu, 11 Aug 2022 05:45:56 +0000
Message-ID: <186044.rc943111980@nixpkgs.nixlore.dev>
In-Reply-To: <186044.patch.b2f6772497ce@nixpkgs.nixlore.dev>
References: <186044@nixpkgs.nixlore.dev> <186044.patch.b2f6772497ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186044#discussion_r943111980
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "dnsproxy";
> -  version = "0.42.1";
> +  version = "0.43.1";

You probably need to update the `sha256` below as well, so it passes checksum.
