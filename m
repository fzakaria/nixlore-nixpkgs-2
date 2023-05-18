From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Thu, 18 May 2023 08:51:25 +0000
Message-ID: <232488.rc1197571010@nixpkgs.nixlore.dev>
In-Reply-To: <232488.patch.34ede1de42ae@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.patch.34ede1de42ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1197571010
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, wrapQtAppsHook
> +}:
> +
> +mkDerivation rec {
> +  pname = "tremotesf";
> +  version = "2.3.0";
> +
> +  doCheck = true;

This is not needed because it's the implicit default
