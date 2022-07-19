From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Tue, 19 Jul 2022 00:14:57 +0000
Message-ID: <179582.rc923955306@nixpkgs.nixlore.dev>
In-Reply-To: <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev> <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#discussion_r923955306
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -44,109 +45,99 @@ in
> [...]
>      systemd.services.prlshprint = {
> -      description = "Parallels Shared Printer Tool";
> +      description = "Parallels Printing Tool";
>        wantedBy = [ "multi-user.target" ];
>        bindsTo = [ "cups.service" ];
> +      path = [ prl-tools ];
>        serviceConfig = {
>          Type = "forking";

TODO: recheck `Type = "forking"`
