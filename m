From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 11:30:56 +0000
Message-ID: <110454.rc562570498@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc562529941@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc562529941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r562570498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +, openal
> +, alure
> +, libXtst
> +, libX11
> +}:
> +
> +with lib;

That's how we usually do it in nixpkgs and using with lib over the entire file is way uglier than repeating lib a few times.
