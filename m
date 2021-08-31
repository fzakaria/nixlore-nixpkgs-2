From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.poetry*: use native namespaces
Date: Tue, 31 Aug 2021 03:58:01 +0000
Message-ID: <136134.c908877450@nixpkgs.nixlore.dev>
In-Reply-To: <136134@nixpkgs.nixlore.dev>
References: <136134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136134#issuecomment-908877450
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -E 'with import ./. {}; python3.withPackages (ps: with ps; [ poetry poetry-core ])'
this derivation will be built:
  /nix/store/1dqfri5phj687wqh14wq7n48lbg816wi-python3-3.9.6-env.drv
building '/nix/store/1dqfri5phj687wqh14wq7n48lbg816wi-python3-3.9.6-env.drv'...
created 383 symlinks in user environment
/nix/store/qpikiv6cfj8618rn4x6lk3zsz68pch0v-python3-3.9.6-env
```
