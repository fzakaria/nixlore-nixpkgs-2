From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sat, 18 Jul 2026 19:50:45 +0000
Message-ID: <205690.c5012683191@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5012683191
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since some people were talking about `__structuredAttrs` progress in the pyproject tracking, i took a look to get some more up to date idea. I got an idea to classify by builders (with a very wonky python script 😅).

  results
| builder | count |
| :-- | --: |
| buildPythonPackage | 21371 |
| stdenv.mkDerivation | 20642 |
| haskellPackages' mkDerivation | 19531 |
| buildTypstPackage | 5609 |
| build-asdf-system | 4704 |
| buildGoModule | 2883 |
| buildRustPackage | 2479 |
| buildDunePackage | 1913 |
| stdenvNoCC.mkDerivation | 1715 |
| buildPythonApplication | 1662 |
| janePackage | 709 |
| eggDerivation | 621 |
| buildVscodeMarketplaceExtension | 484 |
| buildNpmPackage | 483 |
| postgresqlBuildExtension | 427 |
| mkKdeDerivation | 418 |
| akkuDerivation | 364 |
| buildPecl | 262 |
| buildDotnetModule | 140 |
| symlinkJoin | 114 |
| qtModule | 114 |
| mkLibretroCore | 107 |
| buildHomeAssistantComponent | 106 |
| bundlerApp | 92 |
| buildComposerProject2 | 91 |
| build-idris-package | 81 |
| mkTclDerivation | 73 |
| mkYaziPlugin | 61 |
| buildOctavePackage | 59 |
| buildKodiAddon | 55 |
| clangStdenv.mkDerivation | 54 |
| maven.buildMavenPackage | 52 |
| buildLua | 50 |
| buildPgrxExtension | 49 |
| buildFlutterApplication | 45 |
| buildLuaPackage | 44 |
| buildFishPlugin | 42 |
| mkPythonMetaPackage | 36 |
| perlPackages.buildPerlPackage | 32 |
| buildGo126Module | 31 |
| mkPulumiPackage | 25 |
| resholve.mkDerivation | 24 |
| buildGo125Module | 18 |
| buildDotnetGlobalTool | 11 |
| buildDartApplication | 9 |

- couldnt trivially classify: 1678
- use `overrideAttrs`: 5653
- no `meta.position`: 227
