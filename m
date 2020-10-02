From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Fri, 02 Oct 2020 14:48:53 +0000
Message-ID: <98739.rc498869298@nixpkgs.nixlore.dev>
In-Reply-To: <98739.rc495451411@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev> <98739.rc495451411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739#discussion_r498869298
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

@davidak has a passion for UX, so I wonder if he could suggest a better name for this option.
