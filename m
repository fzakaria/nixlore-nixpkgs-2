From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 12:00:57 +0000
Message-ID: <153211.rc778028759@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777499631@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777499631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778028759
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      specialArgs:    An attribute set of module arguments. Unlike
> +                      `config.modules.args`, these are available for use in
> +                      `imports`.
> +
> +    Return:
> +
> +      An attribute set containing `config.system.build.toplevel` among other
> +      attributes. See `lib.evalModules`.

`evalModules` isn't in the Nixpkgs manual yet (nor NixOS manual, which would be "wrong").
Would love to fix that, but that's for another time.

Changing it to "`lib.evalModules` in the Nixpkgs library".
