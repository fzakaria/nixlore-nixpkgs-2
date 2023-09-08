From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 3.20.1 -> 3.43.1
Date: Fri, 08 Sep 2023 14:53:53 +0000
Message-ID: <254041.rc1319977089@nixpkgs.nixlore.dev>
In-Reply-To: <254041.patch.a69b110dfb17@nixpkgs.nixlore.dev>
References: <254041@nixpkgs.nixlore.dev> <254041.patch.a69b110dfb17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254041#discussion_r1319977089
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -156,12 +151,16 @@ buildPythonPackage rec {
>      # makes pytest freeze 50% of the time
>      "test/test_interfaces.py"
>    ];
> -  #pytestFlagsArray = [ "-x" "-W" "ignore" ]; # uncomment for debugging help
> +  pytestFlagsArray = [
> +    "-x"  # abort on first failiure

```suggestion
    "-x"  # abort on first failure
```
