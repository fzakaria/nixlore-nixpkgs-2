From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] minimacy: init at 0.6.2
Date: Wed, 18 Jan 2023 19:20:38 +0000
Message-ID: <211400.rc1073974494@nixpkgs.nixlore.dev>
In-Reply-To: <211400.patch.78afd4d4727f@nixpkgs.nixlore.dev>
References: <211400@nixpkgs.nixlore.dev> <211400.patch.78afd4d4727f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211400#discussion_r1073974494
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "minimacy";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ambermind";
> +    repo = "minimacy";
> +    rev = "refs/tags/${version}";

```suggestion
    rev =  version;
```
