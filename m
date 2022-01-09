From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: use fetchFromGitea
Date: Sun, 09 Jan 2022 20:39:48 +0000
Message-ID: <154182.rc780829172@nixpkgs.nixlore.dev>
In-Reply-To: <154182.patch.d7c535924979@nixpkgs.nixlore.dev>
References: <154182@nixpkgs.nixlore.dev> <154182.patch.d7c535924979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154182#discussion_r780829172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wownero/default.nix b/pkgs/applications/blockchains/wownero/default.nix
> @@ -23,6 +15,12 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = false;
>    };
>  
> +  randomwow = fetchgit {
> +    url = "https://git.wownero.com/wownero/RandomWOW.git";
> +    rev = "${randomwowVersion}";

```suggestion
    rev = randomwowVersion;
```
