From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds Rubik font v2.200
Date: Thu, 15 Jul 2021 21:39:00 +0000
Message-ID: <130217.rc670822703@nixpkgs.nixlore.dev>
In-Reply-To: <130217.r707840973@nixpkgs.nixlore.dev>
References: <130217@nixpkgs.nixlore.dev> <130217.r707840973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130217#discussion_r670822703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/rubik/rubik.nix b/pkgs/data/fonts/rubik/rubik.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "0hd7969zdwzsyp5dsjlxhpg23byk1i05n2bb42sfr793pvc5g20d";
> +
> +  meta = with lib; {
> +    homepage = "https://fonts.google.com/specimen/Rubik";
> +    description = "Rubik Fonts";

```suggestion
    description = "Rubik Font - is a 5 weight Roman + Italic family.";
```
