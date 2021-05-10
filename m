From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: fix x86_64-linux build
Date: Mon, 10 May 2021 05:11:52 +0000
Message-ID: <122414.c836182687@nixpkgs.nixlore.dev>
In-Reply-To: <122414@nixpkgs.nixlore.dev>
References: <122414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122414#issuecomment-836182687
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:

```text
building '/nix/store/2fsaxh0h82y4fibsmmxpm7m05fpr5706-1aa9215e7fc360de05da9b7ec2cd68f1940af8b2.patch.drv'...
building '/nix/store/17vldx9qmwjixmnvbhljlrbllqjjwgj5-7a6da26be6a830f4e1255091952cc0a1326a4520.patch.drv'...

trying https://github.com/Aegisub/Aegisub/commit/7a6da26be6a830f4e1255091952cc0a1326a4520.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/Aegisub/Aegisub/commit/1aa9215e7fc360de05da9b7ec2cd68f1940af8b2.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   655  100   655    0     0   1597      0 --:--:-- --:--:-- --:--:--  1597
hash mismatch in fixed-output derivation '/nix/store/41397xd8cd3yi0fzsapp33c6728ywx4w-7a6da26be6a830f4e1255091952cc0a1326a4520.patch':
  wanted: sha256:1my6ldrwlfxzmpdbw840adrjvzbz2yi4ixzv4abz5lcnk2c3nxf5
  got:    sha256:0k5bf5ijmpdni4xr6k073r8j27f14yz1qcp2yw6qwrb564idr97x
```
