From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono6: 6.0.0.313 -> 6.12.0.90
Date: Fri, 06 Nov 2020 22:39:38 +0000
Message-ID: <102919.r525538078@nixpkgs.nixlore.dev>
In-Reply-To: <102919@nixpkgs.nixlore.dev>
References: <102919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102919#pullrequestreview-525538078
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/102919
8 packages marked as broken and skipped:
dotnetPackages.ExtCore gdata-sharp monodevelop python27Packages.pythonnet python37Packages.pythonnet python38Packages.pythonnet scallion ue4

7 packages failed to build:
dotnetPackages.FSharpAutoComplete dotnetPackages.FSharpCompilerService foundationdb60 fsharp41 python27Packages.foundationdb60 python37Packages.foundationdb60 python38Packages.foundationdb60

148 packages built:
appindicator-sharp avrdudess bless boogie btcpayserver ckan convchain dafny dbus-sharp-1_0 dbus-sharp-2_0 dbus-sharp-glib-1_0 dbus-sharp-glib-2_0 dotnetPackages.Autofac dotnetPackages.Deedle dotnetPackages.ExcelDna dotnetPackages.ExcelDnaRegistration dotnetPackages.FSharpCompilerCodeDom dotnetPackages.FSharpCompilerTools dotnetPackages.FSharpCore302 dotnetPackages.FSharpCore3125 dotnetPackages.FSharpCore4001 dotnetPackages.FSharpCore4117 dotnetPackages.FSharpData dotnetPackages.FSharpData225 dotnetPackages.FSharpDataSQLProvider dotnetPackages.FSharpFormatting dotnetPackages.Fake dotnetPackages.Fantomas dotnetPackages.FsCheck dotnetPackages.FsCheck262 dotnetPackages.FsCheckNunit dotnetPackages.FsLexYacc dotnetPackages.FsLexYacc706 dotnetPackages.FsLexYaccRuntime dotnetPackages.FsPickler dotnetPackages.FsUnit dotnetPackages.FuzzyLogicLibrary dotnetPackages.GitVersionTree dotnetPackages.MathNetNumerics dotnetPackages.MaxMindDb dotnetPackages.MaxMindGeoIP2 dotnetPackages.MicrosoftDiaSymReader dotnetPackages.MicrosoftDiaSymReaderPortablePdb dotnetPackages.MonoAddins dotnetPackages.MonoNat dotnetPackages.NDeskOptions dotnetPackages.NUnit dotnetPackages.NUnit3 dotnetPackages.NUnit350 dotnetPackages.NUnitConsole dotnetPackages.NUnitRunners dotnetPackages.NewtonsoftJson dotnetPackages.Nuget dotnetPackages.OpenNAT dotnetPackages.Paket dotnetPackages.Projekt dotnetPackages.RestSharp dotnetPackages.SharpFont dotnetPackages.SharpZipLib dotnetPackages.SmartIrc4net dotnetPackages.StyleCopMSBuild dotnetPackages.StyleCopPlusMSBuild dotnetPackages.Suave dotnetPackages.SystemCollectionsImmutable dotnetPackages.SystemCollectionsImmutable131 dotnetPackages.SystemReflectionMetadata dotnetPackages.SystemValueTuple dotnetPackages.UnionArgParser dotnetbuildhelpers duplicati eventstore foundationdb foundationdb51 foundationdb52 fsharp gio-sharp gnome-sharp gtk-sharp-2_0 gtk-sharp-3_0 gtk-sharp-beans haskellPackages.clr-bindings haskellPackages.clr-host haxePackages.hxcs hyena jackett keepass keepass-keeagent keepass-keepasshttp keepass-keepassrpc keepass-otpkeyprov kodiPlugins.steam-launcher lidarr lutris midisheetmusic mono mono-addins mono4 mono6 msbuild nbxplorer notify-sharp omnisharp-roslyn openra openraPackages.engines.bleed openraPackages.engines.playtest openraPackages.mods.ca openraPackages.mods.d2 openraPackages.mods.dr openraPackages.mods.gen openraPackages.mods.kknd openraPackages.mods.mw openraPackages.mods.ra2 openraPackages.mods.raclassic openraPackages.mods.rv openraPackages.mods.sp openraPackages.mods.ss openraPackages.mods.ura openraPackages.mods.yr osu-lazer pash pdfmod pinta python-language-server python27Packages.foundationdb51 python27Packages.foundationdb52 python27Packages.foundationdb61 python37Packages.foundationdb51 python37Packages.foundationdb52 python37Packages.foundationdb61 python38Packages.foundationdb51 python38Packages.foundationdb52 python38Packages.foundationdb61 radarr ryujinx sonarr sparkleshare steam steam-run steam-run-native steamcmd supertux-editor syntex taglib-sharp tomboy vscode-extensions.ms-vscode.cpptools wasabibackend wavefunctioncollapse webkit2-sharp

```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
