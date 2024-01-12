From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Fri, 12 Jan 2024 20:10:28 +0000
Message-ID: <190129.c1889890356@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1889890356
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to be working perfectly on amd64:
- [x] `dotnet --info` reports correct info (sdk, runtime and aspnetcore);
- [x] `dotnet new console` doesn't error;
- [x] `dotnet restore` works properly;
- [x] `dotnet add package` runs successfully;
- [x] `dotnet clean` works successfully;
- [x] `dotnet publish` works successfully;
- [x] Can run source-built compiled binaries with the source-built runtime:
  - [x] Through the `dotnet` binary and `.dll` build result;
  - [x] Through the apphost using `DOTNET_ROOT`.
- [x] Can run binaries compiled in other systems using the source-build runtime:
  - [x] Through the `dotnet` binary and the `.dll`;
  - [x] Through the apphost using `DOTNET_ROOT`.
- [x] Can run ASP.NET Core applications compiled with the source-build SDK using the source-build ASP.NET Core runtime:
  - [x] Through the `dotnet` binary and the `.dll`;
  - [x] Through the apphost using `DOTNET_ROOT`.
