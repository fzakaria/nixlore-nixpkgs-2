From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 09:50:56 +0000
Message-ID: <245435.rc1274693228@nixpkgs.nixlore.dev>
In-Reply-To: <245435.patch.207166a65d5a@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev> <245435.patch.207166a65d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#discussion_r1274693228
X-GitHub-Login: SuperSandro2000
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

```suggestion
    description = "Modern web UI for various torrent clients with a Node.js backend and React frontend";
```
