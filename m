From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2023.1.4 -> 2023.2
Date: Sat, 12 Aug 2023 08:42:08 +0000
Message-ID: <247219.r1574939470@nixpkgs.nixlore.dev>
In-Reply-To: <247219@nixpkgs.nixlore.dev>
References: <247219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247219#pullrequestreview-1574939470
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In jetbrains/default.nix, please replace both instances of `dotnet-sdk_6` with `dotnet-sdk_7`. Otherwise rider doesn't start anymore.

Log
```
/nix/store/llpywjvq8ivdf68ip5a78rq0rk2dlprg-rider-2023.2/rider/lib/ReSharperHost/linux-x64/Rider.Backend --runtimeconfig /nix/store/llpywjvq8ivdf68ip5a78rq0rk2dlprg-rider-2023.2/rider/lib/ReSharperHost/Rider.Backend.netcore.runtimeconfig.json --Port=44061 --enablecpp
You must install or update .NET to run this application.

App: /nix/store/llpywjvq8ivdf68ip5a78rq0rk2dlprg-rider-2023.2/rider/lib/ReSharperHost/linux-x64/Rider.Backend
Architecture: x64
Framework: 'Microsoft.NETCore.App', version '7.0.0' (x64)
.NET location: /nix/store/llpywjvq8ivdf68ip5a78rq0rk2dlprg-rider-2023.2/rider/lib/ReSharperHost/linux-x64/dotnet

The following frameworks were found:
  6.0.20 at [/nix/store/llpywjvq8ivdf68ip5a78rq0rk2dlprg-rider-2023.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App]

Learn about framework resolution:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&framework_version=7.0.0&arch=x64&rid=nixos.23.11-x64
```
