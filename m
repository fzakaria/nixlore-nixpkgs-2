From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: 1.3.1 -> 1.3.2
Date: Sun, 09 Jul 2023 18:59:49 +0000
Message-ID: <242290.c1627797213@nixpkgs.nixlore.dev>
In-Reply-To: <242290@nixpkgs.nixlore.dev>
References: <242290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242290#issuecomment-1627797213
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi @NickCao 

```shell
nix build .#iina
error: hash mismatch in fixed-output derivation '/nix/store/xhpwbllrvvild7zq3rlm60jdnl1kc3bd-IINA.v1.3.2.dmg.drv':
         specified: sha256-yieAcMc3rqoURsAcc8iAbe1pohlAU3r76FsgUeiNTP8=
            got:    sha256-rF5yv2QHWVUUsyf/u78jWRn4C629GBJgB/i8YnaKHBk=
```

Please see https://github.com/NixOS/nixpkgs/pull/242520

Related:
- https://github.com/iina/iina/discussions/4479#discussioncomment-6392096
- https://github.com/iina/iina/discussions/4479#discussioncomment-6392734
