From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 03 Aug 2022 14:13:01 +0000
Message-ID: <162484.rc936718018@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r936718018
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      default = "/var/lib/keter";
> +      description = ''Mutable state folder for keter'';
> +    };
> +
> +    keterPackage = lib.mkOption {
> +      type = lib.types.package;
> +      default = null;
> +      description = ''The keter package to be used, usually <varname>pkgs.haskellPackages.keter</varname>'';

No crossover from `defaultText` please.
