From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Wed, 27 Sep 2023 23:09:10 +0000
Message-ID: <257714.rc1339320254@nixpkgs.nixlore.dev>
In-Reply-To: <257714.patch.2f169dab5d17@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.patch.2f169dab5d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339320254
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +  pythonImportsCheck = [ "port_for" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kmike/port-for";
> +    description = "A command-line utility and a python library that helps with local TCP ports managment";

```suggestion
    description = "Command-line utility and library that helps with TCP port management";
```
