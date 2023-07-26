From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 21:30:53 +0000
Message-ID: <245435.rc1275502208@nixpkgs.nixlore.dev>
In-Reply-To: <245435.rc1274693228@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev> <245435.rc1274693228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#discussion_r1275502208
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/flood/default.nix b/pkgs/applications/networking/p2p/flood/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # The prepack script runs the build script, which we'd rather do in the build phase.
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +  meta = with lib; {
> +    description = "A modern web UI for various torrent clients with a Node.js backend and React frontend";

Done.
