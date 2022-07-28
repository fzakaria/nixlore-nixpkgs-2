From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.3.1 -> 1.5.0
Date: Thu, 28 Jul 2022 13:22:12 +0000
Message-ID: <183100.rc932211482@nixpkgs.nixlore.dev>
In-Reply-To: <183100.patch.dd02fa02ad49@nixpkgs.nixlore.dev>
References: <183100@nixpkgs.nixlore.dev> <183100.patch.dd02fa02ad49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183100#discussion_r932211482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clvm-tools-rs/default.nix b/pkgs/development/python-modules/clvm-tools-rs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "clvm_tools_rs";
> +  version = "0.1.19";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Chia-Network";
> +    repo = pname;

```suggestion
    repo = "clvm_tools_rs";;
```
