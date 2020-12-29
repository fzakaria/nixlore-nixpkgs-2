From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.12.26 -> 2020.12.29
Date: Tue, 29 Dec 2020 00:17:12 +0000
Message-ID: <107852.c751902953@nixpkgs.nixlore.dev>
In-Reply-To: <107852@nixpkgs.nixlore.dev>
References: <107852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107852#issuecomment-751902953
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting 
```
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-38-x86_64-linux-gnu.so': /nix/store/x3hq7kc2jrsv138i13xp4ppjhz3gzxvd-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.abi3.so': /nix/store/x3hq7kc2jrsv138i13xp4ppjhz3gzxvd-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.so': /nix/store/x3hq7kc2jrsv138i13xp4ppjhz3gzxvd-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory
```
when running `ytdl --help` under `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 107852"`
