From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 21 Aug 2023 15:13:44 +0000
Message-ID: <250020.rc1300260900@nixpkgs.nixlore.dev>
In-Reply-To: <250020.r1587241824@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.r1587241824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1300260900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "PyYAML"
> +  ];
> +
> +  nativeCheckInputs = [
> +    git
> +    pkg-config
> +    zlib
> +  ] ++ (with python3.pkgs; [

```suggestion
  ] ++ (with python.pkgs; [
```
