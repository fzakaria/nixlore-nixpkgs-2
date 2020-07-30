From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Thu, 30 Jul 2020 22:46:36 +0000
Message-ID: <94197.rc463313074@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r463313074
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lottieconverter/default.nix b/pkgs/tools/misc/lottieconverter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "LottieConverter";
> +  version = "r0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sot-tech";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "r${version}";
```
