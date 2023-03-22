From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 00:19:19 +0000
Message-ID: <222437.rc1144108725@nixpkgs.nixlore.dev>
In-Reply-To: <222437.patch.4ba1d74fac5c@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.patch.4ba1d74fac5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1144108725
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  TYPST_VERSION = src.rev;
> +
> +  meta = with lib; {
> +    description = "A new markup-based typesetting system that is powerful and easy to learn";
> +    homepage = "https://github.com/typst/typst";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ figsoda ];

```suggestion
    maintainers = with maintainers; [ figsoda kanashimia ];
```
