From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyatag: 3.5.1 -> 0.3.6.2
Date: Sat, 14 Jan 2023 12:08:44 +0000
Message-ID: <210683.rc1070256941@nixpkgs.nixlore.dev>
In-Reply-To: <210683.patch.f633713663ce@nixpkgs.nixlore.dev>
References: <210683@nixpkgs.nixlore.dev> <210683.patch.f633713663ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210683#discussion_r1070256941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatag/default.nix b/pkgs/development/python-modules/pyatag/default.nix
> @@ -1,21 +1,22 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "MatsNl";
>      repo = "pyatag";
> -    rev = version;
> -    sha256 = "17x2m7icbby1y2zfc79jpbir2kvyqlrkix9pvvxanm658arsh8c7";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-yJEPDNjEv2lGrBQ78sl7nseVRemsG7hTdBGH5trciYU=";

```suggestion
    hash = "sha256-yJEPDNjEv2lGrBQ78sl7nseVRemsG7hTdBGH5trciYU=";
```
