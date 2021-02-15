From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 15 Feb 2021 11:29:36 +0000
Message-ID: <110491.rc576125925@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575149490@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575149490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r576125925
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

> It seems strange to write this when this doesn't seem to be the standard use case

What should be considered standard use case then?

a. `nix-shell`,
b. `nix-env` or
c. `$HOME/.config/nixpkgs/configuration.nix`.

IIUC the intention of the first section is just about installing Agda. In which case I would vote for c. Maybe we should start the section with

> This section describes how to use Nix to just install Agda. If you also want to build Agda projects using Nix as well see "Writing Agda packages".
> ... [mention configuration.nix]
