From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:39:28 +0000
Message-ID: <221750.rc1159178158@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159159700@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159159700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159178158
X-GitHub-Login: rhendric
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

Heh, I was just inlining what `mkEnableOption` does aside from the description, which I assumed was written to do the best thing. Happy to follow whatever the best practice actually is for boolean options.
