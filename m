From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 13:52:19 +0000
Message-ID: <209941.rc1665745657@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1665411295@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1665411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665745657
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -36,6 +36,8 @@
>  , enableSDL2 ? true
>  , SDL2
>  , gitUpdater
> +, enableGlaxnimate ? true

Not every optional dependency should be a compilation flag, or we'll create an unmaintainable combinatoric explosion of possible flags.
