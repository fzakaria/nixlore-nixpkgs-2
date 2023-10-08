From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borealis-cursors: init at 2.0
Date: Sun, 08 Oct 2023 17:15:33 +0000
Message-ID: <256799.rc1349748551@nixpkgs.nixlore.dev>
In-Reply-To: <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
References: <256799@nixpkgs.nixlore.dev> <256799.patch.0c657bb16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256799#discussion_r1349748551
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borealis-cursors/package.nix b/pkgs/by-name/bo/borealis-cursors/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "borealis-cursors";
> +  version = "2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "alvatip";
> +    repo = "Borealis-cursors";
> +    rev = finalAttrs.version;
> +    sha256 = "1f8fcixzr2y4wc1dhamc885mbnasq5gri6x1hb01yvv98d9k5a6n";

```suggestion
    hash = "sha256-1qgyU0Npbx/AgqGbmF/BWtlVC0KsKtgC48SL/HtkDrk=";
```
