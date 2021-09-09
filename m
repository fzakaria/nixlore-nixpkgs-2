From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 09 Sep 2021 21:34:17 +0000
Message-ID: <135934.c916453328@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-916453328
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not totally stupid this fails to build with
```
error: builder for '/nix/store/nkzra1m2rlx53jxmzv30hpqp1czmhiag-prisma-engines-2.30.2.drv' failed with exit code 1;
       last 10 log lines:
       >    Compiling mongodb-migration-connector v0.1.0 (/build/source/migration-engine/connectors/mongodb-migration-connector)
       >    Compiling query-core v0.1.0 (/build/source/query-engine/core)
       >    Compiling request-handlers v0.1.0 (/build/source/query-engine/request-handlers)
       >     Finished release [optimized] target(s) in 10m 43s
       > Executing cargoInstallPostBuildHook
       > Finished cargoInstallPostBuildHook
       > Finished cargoBuildHook
       > installing
       > Executing cargoInstallHook
       > cp: cannot stat 'target/release/libquery_engine.so': No such file or directory
       For full logs, run 'nix log /nix/store/nkzra1m2rlx53jxmzv30hpqp1czmhiag-prisma-engines-2.30.2.drv'.
error: 1 dependencies of derivation '/nix/store/y712cqrjm0hkwp52fwq7cam2cmffycpb-nix-shell-env.drv' failed to build
```
