From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Fri, 19 Mar 2021 19:05:10 +0000
Message-ID: <116257.rc597914257@nixpkgs.nixlore.dev>
In-Reply-To: <116257.rc597909240@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.rc597909240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r597914257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -127,7 +129,7 @@ where they are known to differ. But there are ways to customize the argument:
>     }
>     ```
>     will result in:
> -   ```shell
> +   ```ShellSesssion

These are not shell sessions (there are no prompts). I would use `shell` at most but perhaps it can do without a language.
