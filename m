From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 16 Aug 2020 18:29:33 +0000
Message-ID: <95104.c674560732@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-674560732
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fwiw, I can build it on archlinux with sandbox and I can successfully play around with `btcpayserver` after installing `dotnet-sdk_3`. Is that dotnet-sdk_3 runtime dependency necessary? The wasabibackend package doesn't seem to require this.

I think it is since this happened https://github.com/NixOS/nixpkgs/pull/95104#discussion_r471132008 

> Is it true that the nbxplorer package is independent and is not a dependency of btcpayserver?

It's possible to run nbxplorer without btcpayserver as stated in the [nbxplorer readme](https://github.com/dgarage/NBXplorer/blob/master/README.md) though I don't think there are many that are doing so.
