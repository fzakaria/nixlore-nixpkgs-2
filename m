From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Thu, 02 Jul 2020 19:03:41 +0000
Message-ID: <91968.c653173705@nixpkgs.nixlore.dev>
In-Reply-To: <91968@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#issuecomment-653173705
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   File "/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/_raw_api.py", line 303, in load_pycryptodome_raw_lib
>     raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
> OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-38-x86_64-linux-gnu.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so', Trying '_raw_ecb.abi3.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so', Trying '_raw_ecb.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so'

looks like an issue with pycryptodome, not this PR
