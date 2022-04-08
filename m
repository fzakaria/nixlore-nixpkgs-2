From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errcheck: 1.6.0 -> unstable-2022-03-26
Date: Fri, 08 Apr 2022 13:52:24 +0000
Message-ID: <167423.rc846134327@nixpkgs.nixlore.dev>
In-Reply-To: <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
References: <167423@nixpkgs.nixlore.dev> <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167423#discussion_r846134327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/errcheck/default.nix b/pkgs/development/tools/errcheck/default.nix
> @@ -2,16 +2,19 @@
> [...]
> +  version = "20220325-${lib.strings.substring 0 7 rev}";
>  
>    src = fetchFromGitHub {
>      owner = "kisielk";
>      repo = "errcheck";
> -    rev = "v${version}";
> -    sha256 = "sha256-Przf2c2jFNdkUq7IOUD7ChXHiSayAz4xTsNzajycYZ0=";
> +    inherit rev;

```suggestion
    rev = "e62617a91f7bd1abab2cbe7f28966188dd85eee0";
```
