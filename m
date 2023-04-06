From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:10:32 +0000
Message-ID: <221750.rc1159159700@nixpkgs.nixlore.dev>
In-Reply-To: <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159159700
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -3,7 +3,101 @@
> [...]
> +        Also see the PERMISSIONS section in man:snapper(8).
> +      '';
> +    };
> +
> +    timelineCleanup = mkOption {
> +      type = types.bool;
> +      default = false;
> +      example = true;

In my opinion this doesn't really add any value. Maybe other people have different opinions, though. :man_shrugging:
