From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.bme680: init at 1.0.5
Date: Sun, 08 Nov 2020 11:10:58 +0000
Message-ID: <103119.rc519354089@nixpkgs.nixlore.dev>
In-Reply-To: <103119.patch.d1dc6f61f9ea@nixpkgs.nixlore.dev>
References: <103119@nixpkgs.nixlore.dev> <103119.patch.d1dc6f61f9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103119#discussion_r519354089
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # requires hardware access
> +  pytestFlagsArray = [ "--ignore=test/test_smbus_integration.py" ];
> +
> +  checkInputs = [ pytestCheckHook pyserial ];
> +
> +  meta = with lib; {
> +    description = "This Python module allows SMBus access through the I2C /dev interface on Linux hosts. The host kernel must have I2C support, I2C device interface support, and a bus adapter driver";

This description is probably too long and detailed?

```suggestion
    description = "Python module for SMBus access through Linux I2C /dev interface";
```
