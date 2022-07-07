From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 07 Jul 2022 06:52:43 +0000
Message-ID: <179681.rc915520138@nixpkgs.nixlore.dev>
In-Reply-To: <179681.rc911916387@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.rc911916387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r915520138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -127,7 +127,7 @@ assert withCryptsetup -> (cryptsetup != null);
>  let
>    wantCurl = withRemote || withImportd;
>    wantGcrypt = withResolved || withImportd;
> -  version = "250.4";
> +  version = "251.2";
>  
>    # Bump this variable on every (major) version change. See below (in the meson options list) for why.
>    # command:

updated.
