From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove bqn mode
Date: Tue, 07 Mar 2023 18:16:41 +0000
Message-ID: <217317.c1458621144@nixpkgs.nixlore.dev>
In-Reply-To: <217317@nixpkgs.nixlore.dev>
References: <217317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217317#issuecomment-1458621144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke `emacsPackages.ligo-mode`.
```
source> unpacking source archive /build/archive.tar.gz?sha=d1073474efc9e0a020a4bcdf5e0c12a217265a3a
error: hash mismatch in fixed-output derivation '/nix/store/3kzk0rbsxjyx1y2dz8narp8bq88jr5n0-source.drv':
         specified: sha256-qlLBgKeabDi0UZNOll4PgXquterQN2zHxoY52AQ980Y=
            got:    sha256-wz9DF9mqi8WUt1Ebd+ueUTA314rKkdbjmoWF8cKuS8I=
error: 1 dependencies of derivation '/nix/store/npavsm83j6wpaqbmbqp95w43gxs39knx-emacs-ligo-mode-20230302.1616.drv' failed to build
```
