From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] to-html: init at 0.1.4
Date: Wed, 26 Jul 2023 08:45:53 +0000
Message-ID: <221364.rc1274590183@nixpkgs.nixlore.dev>
In-Reply-To: <221364.patch.d0d2424bc04f@nixpkgs.nixlore.dev>
References: <221364@nixpkgs.nixlore.dev> <221364.patch.d0d2424bc04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221364#discussion_r1274590183
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/to-html/default.nix b/pkgs/tools/text/to-html/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  version = "0.1.4";
> +  pname = "to-html";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aloso";
> +    repo = pname;

```suggestion
    repo = "to-html";
```

See: https://github.com/nix-community/nixpkgs-lint/issues/21
