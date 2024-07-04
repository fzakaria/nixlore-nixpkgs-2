From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 15:21:07 +0000
Message-ID: <209941.rc1665845787@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1665411295@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1665411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665845787
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -36,6 +36,8 @@
>  , enableSDL2 ? true
>  , SDL2
>  , gitUpdater
> +, enableGlaxnimate ? true

Alright, I don't mind to remove it then. I saw that you plan to work on it now, should I let you do it?
