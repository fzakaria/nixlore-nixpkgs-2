From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 13:04:29 +0000
Message-ID: <153098.rc1102745066@nixpkgs.nixlore.dev>
In-Reply-To: <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r1102745066
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -19,7 +18,18 @@ in
>  
>      services.udisks2 = {
>  
> -      enable = mkEnableOption (lib.mdDoc "udisks2, a DBus service that allows applications to query and manipulate storage devices");
> +      enable = mkEnableOption (mdDoc "udisks2, a DBus service that allows applications to query and manipulate storage devices");
> +
> +      mountRoot = mkOption {

So I suggest:


```suggestion
      mountOnMedia = mkOption {
```

This is literally the title of the link stated as relevant documentation.
