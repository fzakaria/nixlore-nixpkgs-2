From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Thu, 10 Sep 2020 07:48:26 +0000
Message-ID: <95104.c690057740@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-690057740
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kcalvinalvin, thanks!
Please add this [final change](https://github.com/erikarvstedt/nixpkgs/commits/add-btcpayserver-ea), which sets `DOTNET_CLI_TELEMETRY_OPTOUT=1` in the btcpayserver run script. (This isn't needed for nbxplorer because it's built with `dotnet publish`.)
