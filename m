From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Thu, 30 Jul 2020 22:45:40 +0000
Message-ID: <94197.rc463312781@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r463312781
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rlottie/default.nix b/pkgs/development/libraries/rlottie/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rlottie";
> +  version = "v0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Samsung";
> +    repo = pname;
> +    rev = version;


```suggestion
    rev = "v${version}";
```
