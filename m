From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix registry flake type
Date: Sat, 31 Jul 2021 08:20:18 +0000
Message-ID: <131814.rc680328528@nixpkgs.nixlore.dev>
In-Reply-To: <131814.patch.ecae25c3ef13@nixpkgs.nixlore.dev>
References: <131814@nixpkgs.nixlore.dev> <131814.patch.ecae25c3ef13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131814#discussion_r680328528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -458,7 +458,7 @@ in
>                  description = "The flake reference to which <option>from></option> is to be rewritten.";
>                };
>                flake = mkOption {
> -                type = types.unspecified;
> +                type = types.attrs;

Type does not match the default or the example. What's going on with all three?
