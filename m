From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sat, 09 Sep 2023 17:45:44 +0000
Message-ID: <244062.rc1320616752@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320616752
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +, enableClang7 ? false
> +, enableClang8 ? false
> +, enableClang10 ? false
> +, enableClang11 ? false
> +, enableClang12 ? false
> +, enableClang13 ? false
> +, # At least one clang version must be enabled.
> +  enableClang16 ? true

Why?
