From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Tue, 21 Sep 2021 18:27:56 +0000
Message-ID: <138453.rc713311922@nixpkgs.nixlore.dev>
In-Reply-To: <138453.patch.0273a15785b4@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev> <138453.patch.0273a15785b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#discussion_r713311922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sigtool/default.nix b/pkgs/os-specific/darwin/sigtool/default.nix
> @@ -1,24 +1,18 @@
> [...]
> +  version = "0.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "thefloweringash";
>      repo = "sigtool";
> -    rev = "4a3719b42dc91c3f513df94048851cc98e7c7fcf";
> -    sha256 = "04ra1cx7k1sdbkj5yrvl0s3l333vpir8rnm8k1dh2zy1w0a6hpqa";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
