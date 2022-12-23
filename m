From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.7.2 -> 1.7.3
Date: Fri, 23 Dec 2022 13:47:04 +0000
Message-ID: <207414.c1363966297@nixpkgs.nixlore.dev>
In-Reply-To: <207414@nixpkgs.nixlore.dev>
References: <207414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207414#issuecomment-1363966297
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, however, when I try to build I see the following failures:

```
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.Collections. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.unix.Microsoft.Win32.Primitives. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.unix.System.Console. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.unix.System.Diagnostics.Debug. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.Diagnostics.Tools. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.Diagnostics.Tracing. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.Globalization. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.Globalization.Calendars. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.any.System.IO. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer.Rating/BTCPayServer.Rating.csproj : error NU1101: Unable to find package runtime.unix.System.IO.FileSystem. No packages exist with this id in source(s): nugetSource [/private/tmp/nix-build-btcpayserver-1.7.3.drv-0/source/BTCPayServer/BTCPayServer.csproj]
...
```

Can you please advise @IvarWithoutBones @corngood ?
