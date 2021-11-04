From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: Add support for GUI dialogs
Date: Thu, 04 Nov 2021 21:58:27 +0000
Message-ID: <144635.rc743232214@nixpkgs.nixlore.dev>
In-Reply-To: <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
References: <144635@nixpkgs.nixlore.dev> <144635.patch.01537c17e114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144635#discussion_r743232214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28669,6 +28669,7 @@ with pkgs;
>  
>    alfis = callPackage ../applications/blockchains/alfis {
>      inherit (darwin.apple_sdk.frameworks) Cocoa WebKit;
> +    dialog = gnome.zenity;

I don't understand why this is not named zenity.
