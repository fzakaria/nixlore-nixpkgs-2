From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbview: init at 2.0
Date: Wed, 17 Mar 2021 19:36:58 +0000
Message-ID: <116450.rc596326416@nixpkgs.nixlore.dev>
In-Reply-To: <116450.rc594619414@nixpkgs.nixlore.dev>
References: <116450@nixpkgs.nixlore.dev> <116450.rc594619414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116450#discussion_r596326416
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3316,6 +3316,10 @@ in
>  
>    usbsdmux = callPackage ../development/tools/misc/usbsdmux { };
>  
> +  usbview = callPackage ../tools/misc/usbview {
> +    inherit (gnome3) gtk;

Fixed.
