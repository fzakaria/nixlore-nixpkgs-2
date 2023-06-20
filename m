From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Tue, 20 Jun 2023 11:47:54 +0000
Message-ID: <232488.rc1235148906@nixpkgs.nixlore.dev>
In-Reply-To: <232488.rc1233083744@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.rc1233083744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1235148906
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, kwindowsystem
> +, fmt
> +, libpsl
> +, cxxopts
> +, wrapQtAppsHook
> +}:
> +
> +mkDerivation rec {

Thank you for the context/docs. Will tweak things to use finalAttrs & other fixes
