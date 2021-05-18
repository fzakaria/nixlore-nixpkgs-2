From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-csi: init at 3.3.1
Date: Tue, 18 May 2021 09:40:53 +0000
Message-ID: <123472.c843020391@nixpkgs.nixlore.dev>
In-Reply-To: <123472@nixpkgs.nixlore.dev>
References: <123472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123472#issuecomment-843020391
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123472` at 2012042a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- ceph-csi

  1 package built successfully:

- tests.trivial

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/filesystems/ceph-csi/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
