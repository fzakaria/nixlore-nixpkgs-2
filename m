From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Thu, 06 Apr 2023 08:08:02 +0000
Message-ID: <222633.rc1159432603@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156561198@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156561198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1159432603
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, git
> +, glew
> +, SDL2
> +, zlib
> +, minizip
> +, libjpeg
> +, curl
> +, lua5_4

Oops! Thank you. I've fixed that but perhaps just hold off on merging a little longer as I'm just coordinating with someone on a Darwin system to see if we can get the build working for that arch also.
