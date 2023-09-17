From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.1 -> 3.7.2
Date: Sun, 17 Sep 2023 10:45:40 +0000
Message-ID: <255535.r1630067584@nixpkgs.nixlore.dev>
In-Reply-To: <255535@nixpkgs.nixlore.dev>
References: <255535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255535#pullrequestreview-1630067584
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good,

I successfully built and run package tests on my machine.

```
➜  git:(gdal-3.7.2)nix-build -A gdal
/nix/store/qq95rbhgjv67bq32l4775hsaa84q0rx0-gdal-3.7.2
➜  git:(gdal-3.7.2) ✗ nix-build -A gdal.tests
/nix/store/mj016caazw84ibi6y9bm42ms64kzm38d-gdal-tests
```

I don't have a resources to run nixpkgs-review for this package because of too many reverse deps.

Reviewed-by: imincik <imincik@users.noreply.github.com>
