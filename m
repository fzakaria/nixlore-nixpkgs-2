From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.annotated-types: init at 0.5.0
Date: Mon, 10 Jul 2023 02:16:08 +0000
Message-ID: <242542.rc1257647353@nixpkgs.nixlore.dev>
In-Reply-To: <242542.patch.495b199f8fb3@nixpkgs.nixlore.dev>
References: <242542@nixpkgs.nixlore.dev> <242542.patch.495b199f8fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242542#discussion_r1257647353
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annotated-types/default.nix b/pkgs/development/python-modules/annotated-types/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "annotated_types" ];
> +
> +  meta = with lib; {
> +    description = "Reusable constraint types to use with typing.Annotated";
> +    homepage = "https://github.com/annotated-types/annotated-types";

```suggestion
    homepage = "https://github.com/annotated-types/annotated-types";
    changelog = "https://github.com/annotated-types/annotated-types/releases/tag/${src.rev}";
```
Adding the changelog to the meta is helpful for future updates.
