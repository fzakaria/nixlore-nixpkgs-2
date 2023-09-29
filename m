From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:23:58 +0000
Message-ID: <258012.rc1341724957@nixpkgs.nixlore.dev>
In-Reply-To: <258012.rc1341720215@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.rc1341720215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341724957
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,90 @@
> [...]
> +        type = types.str;
> +      };
> +
> +      group = mkOption {
> +        description = "Group under which Audiobookshelf runs.";
> +        default = "audiobookshelf";
> +        type = types.str;
> +      };

Ah I saw https://github.com/NixOS/nixpkgs/pull/245184#issuecomment-1740589609, seems like you have a use case for it.
