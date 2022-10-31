From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.19.1 -> 0.23.0
Date: Mon, 31 Oct 2022 21:49:14 +0000
Message-ID: <198121.c1297727738@nixpkgs.nixlore.dev>
In-Reply-To: <198121@nixpkgs.nixlore.dev>
References: <198121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198121#issuecomment-1297727738
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash-mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/8vnd53mwx5wqalv7dnw5xn9syiyc9a7r-signald-deps-0.23.0.drv':
         specified: sha256-ANiNDdTuCuDEH5zUPsrVF6Uegdq3zVsMv+uMtYRX0jE=
            got:    sha256-6VpKKj4FrPwj5M/2OWmN/fq/naJmxKGOFNR1fhtX0mo=
```

With the fixed hash, signald works again for me.
