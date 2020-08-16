From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 16 Aug 2020 18:01:33 +0000
Message-ID: <95104.r468083003@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#pullrequestreview-468083003
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the package! I am not qualified to review dotnet packaging but is there an existing similar package already? Fwiw, I can build it on archlinux with sandbox and I can successfully play around with `btcpayserver` after installing `dotnet-sdk_3`. Is that dotnet-sdk_3 runtime dependency necessary? The wasabibackend package doesn't seem to require this.

Is it true that the nbxplorer package is independent and is not a dependency of btcpayserver?
