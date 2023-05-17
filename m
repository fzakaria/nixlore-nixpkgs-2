From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird evaluation behavior with nvidia driver and broken kernels
Date: Wed, 17 May 2023 21:08:48 +0000
Message-ID: <232303.c1552086746@nixpkgs.nixlore.dev>
In-Reply-To: <232303@nixpkgs.nixlore.dev>
References: <232303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232303#issuecomment-1552086746
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No message at all, it starts building the `kernel.configfile` package even through the `kernel` package is marked as broken.

Somehow it is creating a derivation for the `linux_5_4_hardened.kernel` package, even though that package is marked as broken.
