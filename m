From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbview: init at 2.0
Date: Wed, 17 Mar 2021 21:05:52 +0000
Message-ID: <116450.rc596382075@nixpkgs.nixlore.dev>
In-Reply-To: <116450.patch.367c987fb2e5@nixpkgs.nixlore.dev>
References: <116450@nixpkgs.nixlore.dev> <116450.patch.367c987fb2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116450#discussion_r596382075
X-GitHub-Login: dotlambda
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

```suggestion
```
