From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Sun, 09 May 2021 19:31:20 +0000
Message-ID: <119452.rc628933050@nixpkgs.nixlore.dev>
In-Reply-To: <119452.rc613541026@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev> <119452.rc613541026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#discussion_r628933050
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,137 +1,134 @@
> [...]
> +        #
> +        # global-deps.patch makes it possible to use REBAR_GLOBAL_PLUGINS to
> +        # instruct rebar3 to always load a certain plugin. It is necessary since
> +        # REBAR_GLOBAL_CONFIG_DIR doesn't seem to work for this.
> +        patches = [ ./skip-plugins.patch ./global-plugins.patch ];
> +      }));
> +    in stdenv.mkDerivation {
> +      name = "rebar3-with-plugins";

+1
