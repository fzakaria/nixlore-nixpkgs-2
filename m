From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Fri, 22 Jan 2021 15:36:11 +0000
Message-ID: <110491.rc562715114@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc562714283@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc562714283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r562715114
X-GitHub-Login: turion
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

Yet another possibility would be `nix-env -iA nixos.agda`.

This is the command suggested by https://search.nixos.org/packages?channel=unstable&show=agda&from=0&size=30&sort=relevance&query=agda, and also by the shell:

```
$ agda
The program ‘agda’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.agda
```
