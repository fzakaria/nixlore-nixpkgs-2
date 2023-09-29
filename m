From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:32:43 +0000
Message-ID: <258012.rc1341730769@nixpkgs.nixlore.dev>
In-Reply-To: <258012.rc1341720215@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.rc1341720215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341730769
X-GitHub-Login: ambroisie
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

I wonder if we could use `DynamicUser` _with_ `User`/`Group` for this use-case :thinking:.

This is just me wondering aloud, not a change request on this PR.
