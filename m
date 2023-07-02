From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Sun, 02 Jul 2023 02:40:14 +0000
Message-ID: <240183.rc1249124486@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.24a4b76dd45f@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.24a4b76dd45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1249124486
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/newick/default.nix b/pkgs/development/python-modules/newick/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "newick"
> +  ];
> +
> +  meta = with lib; {
> +    description = "python package to read and write the Newick format";

```suggestion
    description = "A python package to read and write the Newick format";
```
The first charactor of the description must be capitalized.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
