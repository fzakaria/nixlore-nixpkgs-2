From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asn1tools: 0.163.0 -> 0.164.0
Date: Sun, 28 Aug 2022 11:03:00 +0000
Message-ID: <188475.rc956708955@nixpkgs.nixlore.dev>
In-Reply-To: <188475.patch.6ccadbb85fac@nixpkgs.nixlore.dev>
References: <188475@nixpkgs.nixlore.dev> <188475.patch.6ccadbb85fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188475#discussion_r956708955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
> @@ -6,17 +6,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "eerimoq";
>      repo = "asn1tools";
> -    rev = "v${version}";
> -    sha256 = "sha256-sbwwbwkhlZvCb2emuw1FTBj5pnv9SOtHpAcYPSQqIvM=";
> +    rev = version;
> +    hash= "sha256-sbwwbwkhlZvCb2emuw1FTBj5pnv9SOtHpAcYPSQqIvM=";

```suggestion
     hash = "sha256-sbwwbwkhlZvCb2emuw1FTBj5pnv9SOtHpAcYPSQqIvM=";
```
