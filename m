From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotnet license
Date: Tue, 12 Mar 2024 13:27:32 +0000
Message-ID: <169427.c1991652332@nixpkgs.nixlore.dev>
In-Reply-To: <169427@nixpkgs.nixlore.dev>
References: <169427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169427#issuecomment-1991652332
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some input into this discussion, I've downloaded the following tarballs from the Microsoft website:
- .NET 8
  - SDK (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - ASP.NET Core Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
- .NET 7
  - SDK (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - ASP.NET Core Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
- .NET 6
  - SDK (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)
  - ASP.NET Core Runtime (MacOS x64, MacOS AArch64, Linux x64, Linux AArch64)

The `LICENSE.txt` for them was all MIT.
```
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-6.0.27-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-6.0.27-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-6.0.27-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-6.0.27-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-7.0.16-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-7.0.16-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-7.0.16-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-7.0.16-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-8.0.2-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-8.0.2-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-8.0.2-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  aspnetcore-runtime-8.0.2-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-6.0.27-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-6.0.27-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-6.0.27-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-6.0.27-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-7.0.16-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-7.0.16-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-7.0.16-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-7.0.16-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-8.0.2-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-8.0.2-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-8.0.2-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-runtime-8.0.2-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-6.0.419-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-6.0.419-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-6.0.419-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-6.0.419-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-7.0.406-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-7.0.406-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-7.0.406-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-7.0.406-osx-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-8.0.201-linux-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-8.0.201-linux-x64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-8.0.201-osx-arm64/LICENSE.txt
cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  dotnet-sdk-8.0.201-osx-x64/LICENSE.txt
```
I'm still in the process of evaluating the `ThirdPartyNotices.txt` for the rest, but I think they're all safe to redistribute as well if anyone wants to help me check: https://gist.github.com/GGG-KILLER/9885555747457d4cacd6eb16dc9c7de3

So tl;dr: I think this is not a worry we need to have at the moment unless if MS changes the license for .NET
