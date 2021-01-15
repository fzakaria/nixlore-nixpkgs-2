From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:41:20 +0000
Message-ID: <109461.rc558427879@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558427879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/bluespec.nix b/pkgs/development/compilers/yosys/plugins/bluespec.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "yosys-bluespec";
> +  version = "2021.01.14";
> +
> +  src = fetchFromGitHub {
> +    owner  = "thoughtpolice";
> +    repo   = "yosys-bluespec";
> +    rev    = "7a0c609e9b601560067c34b8ce41e89ea4a397d4";

```suggestion
    owner = "thoughtpolice";
    repo = "yosys-bluespec";
    rev = "7a0c609e9b601560067c34b8ce41e89ea4a397d4";
```
