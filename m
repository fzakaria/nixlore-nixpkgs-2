From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Sun, 14 Feb 2021 22:20:33 +0000
Message-ID: <110491.rc575873494@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575149490@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575149490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r575873494
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -2,34 +2,126 @@
>  
>  ## How to use Agda
>  
> -Agda can be installed from `agda`:
> +Agda is available as the [agda](https://search.nixos.org/packages?channel=unstable&show=agda&from=0&size=30&sort=relevance&query=agda)
> +package and can be installed using `nix-env` although creating a `shell.nix` file in your project is preffered

@alexarice I'm a bit confused then. If you don't use `nix-env` nor `nix-shell` how do you install Agda? Do you have an override in `$HOME/.config/nixpkgs`?
