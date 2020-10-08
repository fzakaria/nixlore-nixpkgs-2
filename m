From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 08 Oct 2020 13:06:52 +0000
Message-ID: <93450.rc501704679@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r501704679
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,64 +259,107 @@ in {
> [...]
> +      };
> +
>        customCfg = mkOption {
>          type = types.bool;
>          default = false;
>          description = ''
> -          Allow mediatomb to create and use its own config file inside ${cfg.dataDir}.
> +          Allow ${name} to create and use its own config file inside ${cfg.dataDir}.

Also here. You should probably refer to the options by name instead.
