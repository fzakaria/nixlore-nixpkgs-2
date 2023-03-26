From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Sun, 26 Mar 2023 19:17:48 +0000
Message-ID: <221220.rc1148625870@nixpkgs.nixlore.dev>
In-Reply-To: <221220.rc1141332371@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.rc1141332371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1148625870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook psutil cbor2 pytest-benchmark ];
> +  pythonImportsCheck = [ "pycddl" ];
> +  pytestFlagsArray = [ "--benchmark-disable" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the very useful Rust cddl crate";

If the upstream one is meaningless or otherwise unsuitable, yes.

```suggestion
    description = "Python bindings for the cddl Rust crate";
```
