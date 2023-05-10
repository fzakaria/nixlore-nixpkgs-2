From: "levigross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remmina: Use the system's cert store
Date: Wed, 10 May 2023 14:10:05 +0000
Message-ID: <229485.rc1189972501@nixpkgs.nixlore.dev>
In-Reply-To: <229485.rc1186907313@nixpkgs.nixlore.dev>
References: <229485@nixpkgs.nixlore.dev> <229485.rc1186907313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229485#discussion_r1189972501
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> +      --set SSL_CERT_DIR "/etc/ssl/certs/"

Thank you for the clear and patient explanation. I agree and I changed it to `--set-default`
