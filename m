From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxcso: init at 1.12.0
Date: Sun, 31 May 2020 14:14:26 +0000
Message-ID: <89249.rc432951460@nixpkgs.nixlore.dev>
In-Reply-To: <89249.patch.d552a1357125@nixpkgs.nixlore.dev>
References: <89249@nixpkgs.nixlore.dev> <89249.patch.d552a1357125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89249#discussion_r432951460
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/maxcso/default.nix b/pkgs/tools/archivers/maxcso/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://github.com/unknownbrackets/maxcso/";
> +    description =
> +      "A fast ISO to CSO compression program for use with PSP and PS2 emulators, which uses multiple algorithms for best compression ratio";
> +    maintainers = [ maintainers.david-sawatzke ];

```suggestion
    maintainers = with maintainers; [ david-sawatzke ];
```
