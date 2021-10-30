From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux hardened 5.14
Date: Sat, 30 Oct 2021 10:57:30 +0000
Message-ID: <143826.c955190495@nixpkgs.nixlore.dev>
In-Reply-To: <143826@nixpkgs.nixlore.dev>
References: <143826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143826#issuecomment-955190495
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/133587 for reasoning why `linux_latest_hardened` was dropped.
The attribute set you are looking for is named `linuxPackages_5_14_hardened` or `linuxKernel.packages.linux_5_14_hardened`.
