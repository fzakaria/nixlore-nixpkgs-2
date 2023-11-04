From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Physlock switch branch
Date: Sat, 04 Nov 2023 14:57:22 +0000
Message-ID: <170948.rc1382412254@nixpkgs.nixlore.dev>
In-Reply-To: <170948.patch.8aa4974f37a3@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev> <170948.patch.8aa4974f37a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948#discussion_r1382412254
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/physlock/default.nix b/pkgs/misc/screensavers/physlock/default.nix
> @@ -1,17 +1,21 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  version = "13";
> +  version = "2020-07-28";
>    pname = "physlock";
>    src = fetchFromGitHub {
> -    owner = "muennich";
> +    owner = "menglishca";

I think it's a good idea to switch to the different upstream since the one by `muennich` was archived.
