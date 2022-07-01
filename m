From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Fri, 01 Jul 2022 12:25:42 +0000
Message-ID: <179681.rc911916387@nixpkgs.nixlore.dev>
In-Reply-To: <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r911916387
X-GitHub-Login: YorikSar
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

The releaseTimestamp below should be `1653139508`
