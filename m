From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.pixiecore: add quick option
Date: Mon, 25 Apr 2022 10:40:42 +0000
Message-ID: <168215.rc857490981@nixpkgs.nixlore.dev>
In-Reply-To: <168215.patch.f11c09b21df2@nixpkgs.nixlore.dev>
References: <168215@nixpkgs.nixlore.dev> <168215.patch.f11c09b21df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168215#discussion_r857490981
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -38,6 +38,12 @@ in
>          description = "Handle DHCP traffic without binding to the DHCP server port";
>        };
>  
> +      quick = mkOption {

Shouldn't this option be used somewhere?
