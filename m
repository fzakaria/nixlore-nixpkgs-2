From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Mon, 13 Nov 2023 01:22:40 +0000
Message-ID: <256882.rc1390543351@nixpkgs.nixlore.dev>
In-Reply-To: <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev> <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#discussion_r1390543351
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/neothesia/default.nix b/pkgs/applications/audio/neothesia/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PolyMeilex";
> +    repo = "Neothesia";
> +    rev = "d724865059e876f14a3b92ba18a1c5dbe3485131";
> +    hash = "sha256-CnVfv0iCuUgZcmtpxg8+wgG7r8HsLdKgjCbbNu5o76c=";
> +  };
> +
> +  strictDeps = true;

```suggestion
```

This is implicit for `buildRustPackage`
