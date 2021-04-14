From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:52:31 +0000
Message-ID: <119443.rc613456655@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613450756@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613450756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613456655
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,69 @@
> [...]
> +    enable = mkEnableOption "Podgrab, a self-hosted podcast manager";
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "podgrab";
> +      description = "User account under which podgrab runs.";
> +    };
> +

Ah I did not know that, I didn't see a mention of `PORT` in the project's README. Will try it out and add a test for it.

If I add a port option, I figure we don't need an `openFirewall` option.
