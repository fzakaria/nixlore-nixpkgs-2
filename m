From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Mon, 15 Mar 2021 15:52:06 +0000
Message-ID: <116257.rc594458726@nixpkgs.nixlore.dev>
In-Reply-To: <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r594458726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -145,7 +145,7 @@ print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
>  Executing this script requires a `python3` that has `numpy`. Using what we learned
>  in the previous section, we could startup a shell and just run it like so:
>  
> -```
> +```shell
>  nix-shell -p 'python38.withPackages(ps: with ps; [ numpy ])' --run 'python3 foo.py'

Prompt (`$`) is missing here
