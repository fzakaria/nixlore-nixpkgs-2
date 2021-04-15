From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Thu, 15 Apr 2021 15:57:41 +0000
Message-ID: <118921.rc614195344@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r614195344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +    outputHashMode = "recursive";
> +    nativeBuildInputs = [ aria2 cacert ];
> +    buildCommand = "bash $src --no-check $out";
> +  };
> +
> +# this really is the daemon game engine, the game itself is in the assets
> +in stdenv.mkDerivation rec {
> +  name = "unvanquished-${version}";

```suggestion
  pname = "unvanquished";
```
