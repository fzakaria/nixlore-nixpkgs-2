From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Sun, 03 Mar 2024 20:07:54 +0000
Message-ID: <250020.rc1510380768@nixpkgs.nixlore.dev>
In-Reply-To: <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1510380768
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +  version = "1.63.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "conan-io";
> +    repo = "conan";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-5cvzqIhuP0iw991I0xCqhCTtSy1npHbhoCUx++TPO2I=";

```suggestion
    hash = "sha256-5cvzqIhuP0iw991I0xCqhCTtSy1npHbhoCUx++TPO2I=";
```
