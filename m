From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Wed, 20 Oct 2021 12:15:54 +0000
Message-ID: <133550.rc732713412@nixpkgs.nixlore.dev>
In-Reply-To: <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r732713412
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -100,26 +91,49 @@ let
>  
>      src = fetchurl {
>        url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";

Is there a reason we use this releases instead of https://github.com/fwupd/fwupd?
