From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 09:20:34 +0000
Message-ID: <209941.rc1665411295@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.f8e3db9df1bb@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.f8e3db9df1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665411295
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

Does this need to be optional here?
