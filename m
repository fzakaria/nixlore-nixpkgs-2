From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.bme680: init at 1.0.5
Date: Sun, 08 Nov 2020 13:52:05 +0000
Message-ID: <103119.rc519405311@nixpkgs.nixlore.dev>
In-Reply-To: <103119.patch.d1dc6f61f9ea@nixpkgs.nixlore.dev>
References: <103119@nixpkgs.nixlore.dev> <103119.patch.d1dc6f61f9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103119#discussion_r519405311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook pyserial ];
> +
> +  meta = with lib; {
> +    description = "This Python module allows SMBus access through the I2C /dev interface on Linux hosts. The host kernel must have I2C support, I2C device interface support, and a bus adapter driver";
> +    homepage = "https://github.com/bivab/smbus-cffi";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.mic92 ];

```suggestion
    maintainers = with maintainers; [ mic92 ];
```
