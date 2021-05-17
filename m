From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libidn: 1.36 -> 1.37
Date: Mon, 17 May 2021 08:57:54 +0000
Message-ID: <123330.c842150282@nixpkgs.nixlore.dev>
In-Reply-To: <123330@nixpkgs.nixlore.dev>
References: <123330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123330#issuecomment-842150282
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123330` at ef3582ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1011 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amuleDaemon
- ...

  16032 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- ...

  9 packages built successfully:

- curl
- libidn
- libmysqlclient (libmysqlclient_3_1 ,mariadb-connector-c ,mariadb-connector-c_3_1)
- lua51Packages.luarocks
- luarocks (luaPackages.luarocks)
- lua53Packages.luarocks
- luajitPackages.luarocks
- passExtensions.pass-checkup
- slack-cli

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libidn/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 123330` at ef3582ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  931 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  17868 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- Literate
- MIDIVisualizer
- MMA
- OSCAR
- ...

  13 packages built successfully:

- curl
- imgurbash2
- libidn
- libmysqlclient (libmysqlclient_3_1 ,mariadb-connector-c ,mariadb-connector-c_3_1)
- lua51Packages.luarocks
- luarocks (luaPackages.luarocks)
- lua53Packages.luarocks
- luajitPackages.basexx
- luajitPackages.luarocks
- roswell
- rubyPackages_3_0.curb
- slack-cli
- trafficserver

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libidn/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
