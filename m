From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 31 Jul 2020 19:23:29 +0000
Message-ID: <91121.rc463789448@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc462565083@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc462565083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r463789448
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
> +      acme = 318;

Hm, I guess not actually? I did this assuming it was good practice but there's no requirement for it to be fixed from an implementation POV especially with the acme-fixperms.service
