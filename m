From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Sun, 14 Mar 2021 01:22:27 +0000
Message-ID: <116257.rc593824363@nixpkgs.nixlore.dev>
In-Reply-To: <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r593824363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -3,7 +3,7 @@
>  ## How to use Agda
>  
>  Agda can be installed from `agda`:
> -```
> +```shell

We typically use `ShellSession` since that is what GitHub uses.
