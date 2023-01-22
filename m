From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 02:50:26 +0000
Message-ID: <212032.rc1083382505@nixpkgs.nixlore.dev>
In-Reply-To: <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083382505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -114,16 +118,18 @@ let
> [...]
>      # daemon, plug-ins and libfwupdplugin go to out
>      # CLI programs go to out
>      outputs = [ "out" "lib" "dev" "devdoc" "man" "installedTests" ];
>  
> -    src = fetchurl {
> -      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -      sha256 = "sha256-rfoHQ0zcKexBxA/vRg6Nlwlj/gx+hJ3sfzkyrbFh+IY=";
> +    src = fetchFromGitHub {

What is the point of switching to GitHub?
