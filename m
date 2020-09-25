From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 15:57:09 +0000
Message-ID: <98767.rc495083068@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495083068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  checkInputs = [
> +    python3Packages.networkx
> +  ];
> +
> +  meta = {
> +    description = "HotDoc: the tastiest API documentation system";
> +    homepage = "https://hotdoc.github.io/";
> +    license = with lib.licenses; [ lgpl2Plus ];

```suggestion
    license = with lib.licenses; [ lgpl21Plus ];
```
