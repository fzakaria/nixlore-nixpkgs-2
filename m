From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Sat, 18 Jun 2022 11:54:11 +0000
Message-ID: <177658.rc900851008@nixpkgs.nixlore.dev>
In-Reply-To: <177658.rc900481150@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.rc900481150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r900851008
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -90,11 +117,24 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    postFixup = ''
>      wrapPythonPrograms "$out $pythonPath"
>    '';
>  
> -  meta = with lib; {
> +  meta = {

Fixed in #178139.
