From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:39:01 +0000
Message-ID: <114449.rc588961736@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "unstable-2021-03-04";
> +  git-version = "0.1.0-6-ga04f283";
> +  softwareName = "Glow";
> +  gerbil-package = "mukn/glow";
> +  version-path = "version";
> +  gerbilInputs = with gerbilPackages;
> +    [gerbil-utils gerbil-crypto gerbil-poo gerbil-persist gerbil-ethereum
> +     gerbil-libp2p smug-gerbil];

```suggestion
    [ gerbil-utils gerbil-crypto gerbil-poo gerbil-persist gerbil-ethereum
     gerbil-libp2p smug-gerbil ];
```
