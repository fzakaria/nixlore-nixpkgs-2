From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.1
Date: Sat, 01 Oct 2022 21:03:36 +0000
Message-ID: <192926.r1127567216@nixpkgs.nixlore.dev>
In-Reply-To: <192926@nixpkgs.nixlore.dev>
References: <192926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192926#pullrequestreview-1127567216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is failing to build:

```
BUILD FAILED
/private/tmp/nix-build-dataexplorer-3.7.1.drv-0/dataexplorer-3.7.1/build/build.xml:318: The following error occurred while executing this line:
/private/tmp/nix-build-dataexplorer-3.7.1.drv-0/dataexplorer-3.7.1/build/build.xml:382: The following error occurred while executing this line:
/private/tmp/nix-build-dataexplorer-3.7.1.drv-0/dataexplorer-3.7.1/build/build.xml:417: /nix/store/nz8i3w5ffvn1bi04d7ng01q887ajcpmh-dataexplorer-3.7.1/share/private/tmp/nix-build-dataexplorer-3.7.1.drv-0/dataexplorer-3.7.1/build/target/Mac_64/DataExplorer.app/Contents/Resources/runtime/bin does not exist.
Total time: 2 seconds
```
