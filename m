From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: 2021-02-14T04-28-06Z -> 2021-02-19T05-34-40Z
Date: Sun, 21 Feb 2021 01:42:21 +0000
Message-ID: <113853.c782778983@nixpkgs.nixlore.dev>
In-Reply-To: <113853@nixpkgs.nixlore.dev>
References: <113853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113853#issuecomment-782778983
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113853` at ba701c3c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio-client <https://gist.github.com/e9e4345b59ed191bab47c8fb58487152>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
