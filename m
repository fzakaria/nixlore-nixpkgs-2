From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: 1.3.4 -> 1.3.5
Date: Wed, 11 Jan 2023 20:29:15 +0000
Message-ID: <207065.rc1067428770@nixpkgs.nixlore.dev>
In-Reply-To: <207065.patch.e17ff3ff4503@nixpkgs.nixlore.dev>
References: <207065@nixpkgs.nixlore.dev> <207065.patch.e17ff3ff4503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207065#discussion_r1067428770
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -2,48 +2,37 @@
> [...]
> +  version = "1.3.5";
>  
>    src = fetchFromGitHub {
>      owner = "rvaiya";
>      repo = "warpd";
>      rev = "v${version}";
> -    sha256 = "sha256-aNv2/+tREvKlpTAsbvmFxkXzONNt73/061i4E3fPFBM=";
> +    sha256 = "sha256-5B3Ec+R1vF2iI0ennYcsRlnFXJkSns0jVbyAWJA4lTU=";

```suggestion
    hash = "sha256-5B3Ec+R1vF2iI0ennYcsRlnFXJkSns0jVbyAWJA4lTU=";
```
