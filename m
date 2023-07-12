From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Wed, 12 Jul 2023 13:07:39 +0000
Message-ID: <241528.rc1261155120@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1261133303@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1261133303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1261155120
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,147 @@
> [...]
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +
> +    environment = {
> +      systemPackages =
> +        if cfg.loadInNixShell then [cfg.package]

Oops...
