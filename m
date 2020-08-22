From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Z3 4.8.8
Date: Sat, 22 Aug 2020 02:05:45 +0000
Message-ID: <95912.r472888948@nixpkgs.nixlore.dev>
In-Reply-To: <95912@nixpkgs.nixlore.dev>
References: <95912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95912#pullrequestreview-472888948
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/95912
7 packages failed to build:
cryptol petrinizer python37Packages.cozy python37Packages.slither-analyzer python38Packages.cozy slither-analyzer solc

15 packages built:
acl2 boogie cppcheck dafny fstar isabelle python27Packages.z3 python37Packages.z3 python38Packages.z3 rsstail tlaps vampire z3 z3-tptp zz
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
