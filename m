From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yajsv: 1.4.0 -> 1.4.1
Date: Thu, 10 Nov 2022 15:48:38 +0000
Message-ID: <200544.rc1019313318@nixpkgs.nixlore.dev>
In-Reply-To: <200544.patch.6f337ad5093d@nixpkgs.nixlore.dev>
References: <200544@nixpkgs.nixlore.dev> <200544.patch.6f337ad5093d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200544#discussion_r1019313318
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yajsv/default.nix b/pkgs/tools/misc/yajsv/default.nix
> @@ -1,24 +1,22 @@
> [...]
> +  version = "1.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "neilpa";
>      repo = "yajsv";
>      rev = "v${version}";
> -    sha256 = "0smaij3905fqgcjmnfs58r6silhp3hyv7ccshk7n13fmllmsm7v7";
> +    sha256 = "sha256-dp7PBN8yR+gPPUWA+ug11dUN7slU6CJAojuxt5eNTxA=";

Not particularly important but when using the "sha256-" type hashes, then I think it is a bit nicer to use the `hash` attribute:

```suggestion
    hash = "sha256-dp7PBN8yR+gPPUWA+ug11dUN7slU6CJAojuxt5eNTxA=";
```
