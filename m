From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] to-html: init at 0.1.4
Date: Wed, 26 Jul 2023 08:46:33 +0000
Message-ID: <221364.rc1274591135@nixpkgs.nixlore.dev>
In-Reply-To: <221364.patch.d0d2424bc04f@nixpkgs.nixlore.dev>
References: <221364@nixpkgs.nixlore.dev> <221364.patch.d0d2424bc04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221364#discussion_r1274591135
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/to-html/default.nix b/pkgs/tools/text/to-html/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Aloso";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-zkTBjsMFhRz7lVRh8i+XkaJ/qWmTAMPnkH5aDhbHf8U=";
> +  };
> +
> +  cargoSha256 = "sha256-hXc+lB3DKnRZkp1U5wW/vPKSZ0c1UknQCAxDfE7Eubg=";

```suggestion
  cargoHash = "sha256-hXc+lB3DKnRZkp1U5wW/vPKSZ0c1UknQCAxDfE7Eubg=";
```

I'm pretty sure you can use `cargoHash` here instead.
