From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Add GNOME 43
Date: Tue, 27 Sep 2022 11:38:08 +0000
Message-ID: <192929.rc981126742@nixpkgs.nixlore.dev>
In-Reply-To: <192929.rc979450419@nixpkgs.nixlore.dev>
References: <192929@nixpkgs.nixlore.dev> <192929.rc979450419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192929#discussion_r981126742
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -59,8 +59,9 @@ in rec {
>    gnome40Extensions = mapUuidNames (produceExtensionsList "40");
>    gnome41Extensions = mapUuidNames (produceExtensionsList "41");
>    gnome42Extensions = mapUuidNames (produceExtensionsList "42");
> +  gnome43Extensions = mapUuidNames (produceExtensionsList "43");
>  
> -  gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions // gnome42Extensions) [
> +  gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions // gnome42Extensions // gnome43Extensions) [

Three sounds reasonable, especially since this roughly coincides with GNOME's support frame.
