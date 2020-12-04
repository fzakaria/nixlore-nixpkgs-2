From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: 3.1.3 -> 3.1.4
Date: Fri, 04 Dec 2020 22:21:16 +0000
Message-ID: <105902.c739054756@nixpkgs.nixlore.dev>
In-Reply-To: <105902@nixpkgs.nixlore.dev>
References: <105902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105902#issuecomment-739054756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105902` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openhantek6022
```
Scanning dependencies of target OpenHantek_autogen
[  1%] Automatic MOC and UIC for target OpenHantek
[  1%] Built target OpenHantek_autogen
[  2%] Generating openhantek_de.qm
[  4%] Generating openhantek_es.qm
[  5%] Generating openhantek_fr.qm
[  6%] Generating openhantek_it.qm
make[2]: *** [openhantek/CMakeFiles/OpenHantek.dir/build.make:141: openhantek/openhantek_fr.qm] Segmentation fault: 11
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [openhantek/CMakeFiles/OpenHantek.dir/build.make:133: openhantek/openhantek_de.qm] Segmentation fault: 11
make[2]: *** [openhantek/CMakeFiles/OpenHantek.dir/build.make:137: openhantek/openhantek_es.qm] Segmentation fault: 11
make[2]: *** [openhantek/CMakeFiles/OpenHantek.dir/build.make:145: openhantek/openhantek_it.qm] Segmentation fault: 11
make[1]: *** [CMakeFiles/Makefile2:142: openhantek/CMakeFiles/OpenHantek.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
Not broken in master.
