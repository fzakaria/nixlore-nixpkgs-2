From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octosql: init at 0.9.3
Date: Sat, 10 Sep 2022 12:45:30 +0000
Message-ID: <190467.rc967648037@nixpkgs.nixlore.dev>
In-Reply-To: <190467.rc967120344@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev> <190467.rc967120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467#discussion_r967648037
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildGo118Module
> +, fetchFromGitHub
> +}:
> +
> +with lib;
> +
> +buildGo118Module rec {

Thank you for pointing out!
