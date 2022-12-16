From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: unstable-2022-08-30 -> 2.0.0
Date: Fri, 16 Dec 2022 19:03:21 +0000
Message-ID: <206432.rc1051069292@nixpkgs.nixlore.dev>
In-Reply-To: <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
References: <206432@nixpkgs.nixlore.dev> <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206432#discussion_r1051069292
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -15,15 +15,15 @@
> [...]
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "ahrm";
>      repo = "sioyek";
> -    rev = "8d0a63484334e2cb2b0571a07a3875e6ab6c8916";
> -    sha256 = "sha256-29Wxg/VVQPDDzzxKcvMa1+rtiP4bDkPAB/JJsj+F+WQ=";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
