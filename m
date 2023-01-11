From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Wed, 11 Jan 2023 23:27:23 +0000
Message-ID: <209769.rc1067561502@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1065624246@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1065624246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1067561502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    gnused
> +    socat
> +  ];
> +  binPaths = builtins.map (x: "${x}/bin") buildInputs;
> +  paths = builtins.concatStringsSep ":" binPaths;
> +in
> +pkgs.stdenv.mkDerivation {
> +  name = "simple-dlna-browser";

Please take the date of the commit like https://github.com/NixOS/nixpkgs/blob/ee96940bad52677b362baad3150a0931abb74350/pkgs/applications/audio/adlplug/default.nix#L49
