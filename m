From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Wed, 14 Apr 2021 19:48:31 +0000
Message-ID: <119452.rc613541746@nixpkgs.nixlore.dev>
In-Reply-To: <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev> <119452.patch.3682a84e0668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#discussion_r613541746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,137 +1,134 @@
> [...]
> +
> +    bootstrapper = ./rebar3-nix-bootstrap;
> +
> +    buildInputs = [ erlang tree ];
> +
> +    postPatch = ''
> +      mkdir -p _checkouts
> +      mkdir -p _build/default/lib/

```suggestion
      mkdir -p _checkouts _build/default/lib/
```
