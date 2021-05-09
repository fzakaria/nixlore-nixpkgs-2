From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Sun, 09 May 2021 19:37:43 +0000
Message-ID: <119452.rc628933705@nixpkgs.nixlore.dev>
In-Reply-To: <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev> <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#discussion_r628933705
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,67 +1,106 @@
> [...]
> +      repo = pname;
> +      rev = version;
> +      sha256 = "09bnqwli93sq1pcz4h88ks7qg7k8yrjy9fd46yyp8xdl7i4irwy2";
> +    };
> +
> +    bootstrapper = ./rebar3-nix-bootstrap;
> +
> +    buildInputs = [ erlang tree ];

Drop `tree` as I think it is a debugging leftover.
