From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parachute: init at 0.9.1
Date: Sun, 14 Feb 2021 12:33:52 +0000
Message-ID: <110430.rc575802003@nixpkgs.nixlore.dev>
In-Reply-To: <110430.r590043303@nixpkgs.nixlore.dev>
References: <110430@nixpkgs.nixlore.dev> <110430.r590043303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110430#discussion_r575802003
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -878,6 +878,7 @@ mapAliases ({
>      kwin-dynamic-workspaces
>      kwin-tiling
>      krohnkite
> +    parachute

We usually add aliases for backwards compatibility, so I don't we should add one for a new package.
