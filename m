From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-epub: init at unstable-2022-12-25
Date: Thu, 02 Feb 2023 01:08:30 +0000
Message-ID: <213853.rc1093904084@nixpkgs.nixlore.dev>
In-Reply-To: <213853.patch.57a9c1f8e900@nixpkgs.nixlore.dev>
References: <213853@nixpkgs.nixlore.dev> <213853.patch.57a9c1f8e900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213853#discussion_r1093904084
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "mdbook backend for generating an e-book in the EPUB format";
> +    homepage = "https://michael-f-bryan.github.io/mdbook-epub";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [
> +      yuu
> +    ];

```suggestion
    maintainers = with maintainers; [ yuu ];
```
