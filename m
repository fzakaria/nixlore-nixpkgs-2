From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] worker-build: 0.0.17 -> 0.0.18
Date: Mon, 28 Aug 2023 18:48:19 +0000
Message-ID: <251932.rc1307784698@nixpkgs.nixlore.dev>
In-Reply-To: <251932.patch.8585b051d90d@nixpkgs.nixlore.dev>
References: <251932@nixpkgs.nixlore.dev> <251932.patch.8585b051d90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251932#discussion_r1307784698
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/worker-build/default.nix b/pkgs/development/tools/worker-build/default.nix
> @@ -2,16 +2,21 @@
> [...]
> +  version = "0.0.18";
>  
>    src = fetchFromGitHub {
>      owner = "cloudflare";
>      repo = "workers-rs";
>      rev = "v${version}";
> -    sha256 = "sha256-siKIE+RHAnZ8Lj3kWg7jEVo5t10dqc59OMrro26ClWo=";
> +    sha256 = "sha256-z6m14IbMzgycwnQpA28e4taokDSVpfZOKIRmFIwLjbg=";

```suggestion
    hash = "sha256-z6m14IbMzgycwnQpA28e4taokDSVpfZOKIRmFIwLjbg=";
```
