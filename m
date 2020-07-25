From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/espanso: init module
Date: Sat, 25 Jul 2020 00:32:12 +0000
Message-ID: <93483.rc460340215@nixpkgs.nixlore.dev>
In-Reply-To: <93483.rc456967485@nixpkgs.nixlore.dev>
References: <93483@nixpkgs.nixlore.dev> <93483.rc456967485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93483#discussion_r460340215
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -0,0 +1,40 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable espanso
> +        '';
> +      };
> +
> +      package = mkOption {

It's just something I've got used to do in case you'd like to swap it for unstable if you are running stable. I guess a `packageOverride` or an overlay would do the same thing.
