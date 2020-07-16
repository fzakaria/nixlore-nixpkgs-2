From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hwi: init at 1.1.2
Date: Thu, 16 Jul 2020 00:37:02 +0000
Message-ID: <93182.rc455442862@nixpkgs.nixlore.dev>
In-Reply-To: <93182.patch.12d262130bd4@nixpkgs.nixlore.dev>
References: <93182@nixpkgs.nixlore.dev> <93182.patch.12d262130bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93182#discussion_r455442862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "eec460a51eb556500c1eca92015be246d5714cd53171407a76da71e4346048ae";
> +  };
> +
> +  propagatedBuildInputs = [ mnemonic ecdsa typing-extensions hidapi libusb1 pyaes trezor btchip ckcc-protocol ];

with so many inputs, do you mind listing one per line
```suggestion
  propagatedBuildInputs = [
    mnemonic
    ecdsa
    ...
  ];
```
