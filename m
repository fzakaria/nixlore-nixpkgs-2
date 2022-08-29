From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-katex: init at 0.1.9
Date: Mon, 29 Aug 2022 20:43:47 +0000
Message-ID: <188816.rc957778584@nixpkgs.nixlore.dev>
In-Reply-To: <188816.patch.560ab4f71568@nixpkgs.nixlore.dev>
References: <188816@nixpkgs.nixlore.dev> <188816.patch.560ab4f71568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188816#discussion_r957778584
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-katex/default.nix b/pkgs/tools/misc/pandoc-katex/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-PVEQTzkkD6V9DqcIHznfnO1wOARSxutLApaO9dlokTQ=";
> +
> +  meta = with lib; {
> +    description = "Pandoc filter to render math equations using KaTeX";
> +    homepage = "https://github.com/xu-cheng/pandoc-katex";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = with lib.maintainers; [ minijackson pacien ];

```suggestion
    maintainers = with maintainers; [ minijackson pacien ];
```
