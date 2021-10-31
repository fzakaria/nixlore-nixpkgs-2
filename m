From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:05:45 +0000
Message-ID: <144037.rc739889302@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739886952@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739886952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739889302
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      anything you've seen before.
> +
> +      The goal of the game is to reach the flag as quickly as possible. But be
> +      careful not to fall off the level or get crushed by the fractal! There are
> +      24 levels to unlock.
> +    '';
> +
> +    maintainers = with maintainers; [ unclechu ];

This is a matter of preference. I intentionally separate multi-line blocks with an empty lines around to improve readability. I passed this module through `nixfmt` and this stayed unchanged. Is this change necessary?
