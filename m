From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Mon, 28 Jun 2021 12:46:39 +0000
Message-ID: <126208.rc659753995@nixpkgs.nixlore.dev>
In-Reply-To: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r659753995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-l3Ikr4IyUsHItJIC4BaIZZb6vio3bchumbbPI+nxIjQ=";
> +
> +  cargoBuildFlags = [ "--features embed_runtime" ];
> +
> +  meta = with lib; {
> +    description = "A post-modern modal text editor.";

```suggestion
    description = "A post-modern modal text editor";
```
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
