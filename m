From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 09:46:19 +0000
Message-ID: <162484.rc947699777@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc936718018@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc936718018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r947699777
X-GitHub-Login: jappeace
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

I set the defaultText instead of varname, I also set the default to `pkgs.haskellPackages.keter` I'm not sure why I thought I had to set this to null before, it just works now.
