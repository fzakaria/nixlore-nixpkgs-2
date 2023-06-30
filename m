From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 13:47:46 +0000
Message-ID: <240183.rc1247886717@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1247886717
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pythonImportsCheck = [
> +    "msprime"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simulate genealogical trees and genomic sequence data using population genetic models";
> +    homepage = "https://github.com/tskit-dev/msprime";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
https://github.com/tskit-dev/msprime/blob/52abee1ed132ef18c0ad27c3b61be67e3f399a48/msprime/__init__.py#L11-L12
