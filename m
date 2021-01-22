From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Fri, 22 Jan 2021 15:43:02 +0000
Message-ID: <110491.rc562719853@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc562714283@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc562714283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r562719853
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -4,7 +4,7 @@
> 
>  Agda can be installed from `agda`:
>  ```
> -$ nix-env -iA agda
> +$ nix-env -f '<nixpkgs>' -iA agda

To be honest I never use `nix-env` for anything, is there a better way we can word this part of the documentation
