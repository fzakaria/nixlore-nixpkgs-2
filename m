From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 24 Jul 2023 19:31:00 +0000
Message-ID: <238378.rc1272667714@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1272667714
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvoikko/default.nix b/pkgs/development/libraries/libvoikko/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "voikko";
> +    repo = "corevoikko";
> +    rev = "refs/tags/rel-libvoikko-${version}";
> +    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
> +  };
> +
> +  sourceRoot = "source/libvoikko";

```suggestion
  sourceRoot = "${src.name}/libvoikko";
```
