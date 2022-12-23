From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.7.2 -> 1.7.3
Date: Fri, 23 Dec 2022 13:47:06 +0000
Message-ID: <207414.c1363966324@nixpkgs.nixlore.dev>
In-Reply-To: <207414@nixpkgs.nixlore.dev>
References: <207414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207414#issuecomment-1363966324
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails. Could this be related to changes in `build-dotnet-module`?
Hint: [This](https://github.com/NixOS/nixpkgs/pull/206951) might be helpful for your macOS build workflow.

Maybe we should switch the update scripts to use [`build-dotnet-module.fetch-deps`](https://github.com/NixOS/nixpkgs/blob/b651d2fa21ad751cc8441b9a7d57e61bd1f69e44/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L164).
