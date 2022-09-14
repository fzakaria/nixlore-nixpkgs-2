From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Wed, 14 Sep 2022 13:43:17 +0000
Message-ID: <190876.rc970826717@nixpkgs.nixlore.dev>
In-Reply-To: <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r970826717
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  inherit pname version src meta;
> +
> +  nativeBuildInputs = [
> +    undmg
> +  ];
> +
> +  unpackPhase = "undmg $src";

There is a hook for it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/undmg/setup-hook.sh.
```suggestion
```
