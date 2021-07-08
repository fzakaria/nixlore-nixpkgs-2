From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inklecate: init at 1.0.0
Date: Thu, 08 Jul 2021 09:37:08 +0000
Message-ID: <129591.rc666033773@nixpkgs.nixlore.dev>
In-Reply-To: <129591.patch.23a95af60f6b@nixpkgs.nixlore.dev>
References: <129591@nixpkgs.nixlore.dev> <129591.patch.23a95af60f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129591#discussion_r666033773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Work around the "unpacker appears to have produced no directories"
> +  # case that happens when the archive doesn't have a subdirectory.
> +  setSourceRoot = "sourceRoot=$(pwd)";
> +
> +  nativeBuildInputs = [ unzip makeWrapper ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +

```suggestion
```

disable phases which should not run instead.
