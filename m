From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-keycloak: 0.27.0 -> 2.6.0
Date: Wed, 26 Oct 2022 12:22:41 +0000
Message-ID: <197892.rc1005606956@nixpkgs.nixlore.dev>
In-Reply-To: <197892.patch.828e14c52d84@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev> <197892.patch.828e14c52d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892#discussion_r1005606956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
> @@ -3,29 +3,36 @@
> [...]
> -    rev = version;
> -    sha256 = "sha256-XCOfzzUs0K5/peprgpEXY2pX6wYOF7hg9ec1XPEYHCI=";
> +    rev = "v${version}";
> +    sha256 = "sha256-cuj0gJlZDkbJ2HRSMcQvO4nxpjw65CKGEpWCL5sucvg=";
>    };
>  
> +  buildInputs = [
> +    poetry

The used build system is [`poetry-core`](https://github.com/marcospereirampj/python-keycloak/blob/master/pyproject.toml#L76).

```suggestion
    poetry-core
```
