From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.radicale_infcloud: 2017-07-27 -> 2022-04-18
Date: Thu, 05 May 2022 16:32:25 +0000
Message-ID: <157922.c1118778562@nixpkgs.nixlore.dev>
In-Reply-To: <157922@nixpkgs.nixlore.dev>
References: <157922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157922#issuecomment-1118778562
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/idp7kb6772y8h2ins7qvx1yby8hzv98y-python3.10-radicale_infcloud-2022-01-19.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'Radicale_InfCloud-3.1.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./Radicale_InfCloud-3.1.1-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement radicale>=3.1.1 (from radicale-infcloud) (from versions: none)
       > ERROR: No matching distribution found for radicale>=3.1.1
       >
       For full logs, run 'nix log /nix/store/idp7kb6772y8h2ins7qvx1yby8hzv98y-python3.10-radicale_infcloud-2022-01-19.drv'.
error: 1 dependencies of derivation '/nix/store/zk1d201jwc33rn3xznw1l4gzj1dz22bf-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/157922

1 package failed to build:
python310Packages.radicale_infcloud

1 package built:
python39Packages.radicale_infcloud
```
