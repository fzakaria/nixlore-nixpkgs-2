From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Mon, 20 Nov 2023 14:57:09 +0000
Message-ID: <252913.rc1399324146@nixpkgs.nixlore.dev>
In-Reply-To: <252913.patch.cbac543b07aa@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev> <252913.patch.cbac543b07aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#discussion_r1399324146
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -6,14 +6,14 @@
>  
>  let chia = python3Packages.buildPythonApplication rec {
>    pname = "chia";
> -  version = "1.7.0";
> +  version = "2.0.1";

```suggestion
  version = "2.0.1";
  pyproject = true;
```
Could you please add `pyproject = true`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
