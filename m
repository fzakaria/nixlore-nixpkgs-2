From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Sat, 26 Sep 2020 12:20:43 +0000
Message-ID: <98739.rc495451411@nixpkgs.nixlore.dev>
In-Reply-To: <98739.patch.0efec09375ae@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev> <98739.patch.0efec09375ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739#discussion_r495451411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,130 @@
> [...]
> +          duel
> +        '';
> +        default = "";
> +      };
> +
> +      preStart = mkOption {
> +        type = types.lines;
> +        description = "command to execute before starting xonotic";

It might be beneficial to explain this will run in a shell script before the service starts for some context. Additionally, naming this option to something a non developer/sysadmin would understand would be beneficial too. As it stands I feel like you need to be a NixOS developer to understand this option.
