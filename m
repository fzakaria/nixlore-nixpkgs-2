From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update libgpiod from 1.6.4 to 2.0.1
Date: Mon, 31 Jul 2023 07:47:40 +0000
Message-ID: <246018.c1657848938@nixpkgs.nixlore.dev>
In-Reply-To: <246018@nixpkgs.nixlore.dev>
References: <246018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246018#issuecomment-1657848938
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is a problem with the source hash:
```
2023-07-31T07:44:46.2695270Z error: hash mismatch in fixed-output derivation '/nix/store/5m4ipp546z1rw5dvq409bjary6mm28y9-libgpiod-2.0.1.tar.gz.drv':
2023-07-31T07:44:46.2696207Z          specified: sha256-M68o6YheNXZrDYu6u7pEvyPt2tXhTkVZD3Kv/AXYXA8=
2023-07-31T07:44:46.2697395Z             got:    sha256-tu2lU1YWCo5zkG49SOlZ74EpZ4fXZJdbEPJX6WYGaOk=
```

(Found #246252, sorry for the noise)
