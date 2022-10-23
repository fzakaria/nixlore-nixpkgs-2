From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: Add debug option
Date: Sun, 23 Oct 2022 15:20:02 +0000
Message-ID: <194036.rc1002726834@nixpkgs.nixlore.dev>
In-Reply-To: <194036.rc1002711389@nixpkgs.nixlore.dev>
References: <194036@nixpkgs.nixlore.dev> <194036.rc1002711389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194036#discussion_r1002726834
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -14,13 +14,16 @@ in
>  
>      security.polkit.enable = mkEnableOption (lib.mdDoc "polkit");
>  
> +    security.polkit.debug = mkEnableOption (lib.mdDoc "debug logs from polkit. This is required in order to see log messages from rule definitions.");

Isn't the default here false ? https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L95
