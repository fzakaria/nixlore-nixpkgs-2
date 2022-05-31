From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: reduce overlapping withs
Date: Tue, 31 May 2022 02:03:39 +0000
Message-ID: <172777.rc885147370@nixpkgs.nixlore.dev>
In-Reply-To: <172777.patch.44a7bc0b06bb@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev> <172777.patch.44a7bc0b06bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777#discussion_r885147370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -261,8 +261,7 @@ in
>        '';
>  
>        environment.systemPackages =
> -        with libsForQt5;
> -        with plasma5; with kdeGear; with kdeFrameworks;
> +        with plasma5; with kdeFrameworks;

```suggestion
        with plasma5; with kdeGear; with kdeFrameworks;
```
