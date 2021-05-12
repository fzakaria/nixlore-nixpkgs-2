From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 5 -> 6
Date: Wed, 12 May 2021 20:15:04 +0000
Message-ID: <122759.c840067553@nixpkgs.nixlore.dev>
In-Reply-To: <122759@nixpkgs.nixlore.dev>
References: <122759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122759#issuecomment-840067553
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122759` at 4b0dd792 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- bless
- dotnetPackages.ExtCore
- gdata-sharp
- monodevelop
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.pythonnet
- python39Packages.foundationdb51
- ...

  66 packages skipped due to time constraints:

- boogie (dotnetPackages.Boogie)
- btcpayserver
- ckan
- convchain
- dafny (dotnetPackages.Dafny)
- dbus-sharp-1_0
- dbus-sharp-glib-1_0
- dbus-sharp-glib-2_0
- dotnetPackages.ExcelDna
- dotnetPackages.ExcelDnaRegistration
- ...

  3 packages built successfully:

- avrdudess
- juniper
- mono

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122759` at 4b0dd792 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- dotnetPackages.ExtCore
- gdata-sharp
- monodevelop
- python38Packages.pythonnet
- python39Packages.pythonnet
- scallion
- ue4

  118 packages skipped due to time constraints:

- appindicator-sharp
- bless
- boogie (dotnetPackages.Boogie)
- bottles
- btcpayserver
- ckan
- convchain
- dafny (dotnetPackages.Dafny)
- dbus-sharp-1_0
- dbus-sharp-glib-1_0
- ...

  38 packages built successfully:

- avrdudess
- dotnetPackages.Deedle
- dotnetPackages.FSharpCompilerCodeDom
- dotnetPackages.FSharpData225
- dotnetPackages.Fantomas
- dotnetPackages.FsCheck
- dotnetPackages.FsCheck262
- dotnetPackages.FsCheckNunit
- dotnetPackages.FsLexYacc706
- dotnetPackages.FsLexYaccRuntime
- dotnetPackages.FsPickler
- dotnetPackages.FsUnit
- dotnetPackages.FuzzyLogicLibrary
- dotnetPackages.MaxMindGeoIP2
- dotnetPackages.MicrosoftDiaSymReaderPortablePdb
- dotnetPackages.MonoNat
- dotnetPackages.NUnit (dotnetPackages.NUnit2)
- dotnetPackages.NUnit3
- dotnetPackages.NUnit350
- dotnetPackages.NUnitConsole
- dotnetPackages.NewtonsoftJson
- dotnetPackages.OpenNAT
- dotnetPackages.SharpFont
- dotnetPackages.SharpZipLib
- dotnetPackages.SmartIrc4net
- dotnetPackages.StyleCopPlusMSBuild
- dotnetPackages.Suave
- dotnetPackages.SystemCollectionsImmutable
- dotnetPackages.SystemCollectionsImmutable131
- dotnetPackages.SystemReflectionMetadata
- dotnetPackages.SystemValueTuple
- dotnetbuildhelpers
- juniper
- keepass-keeagent
- keepass-keepasshttp
- keepass-keepassrpc
- keepass-otpkeyprov
- mono

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
