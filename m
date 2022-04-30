From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: systemd initrd improvements
Date: Sat, 30 Apr 2022 12:54:59 +0000
Message-ID: <171021.c1113984309@nixpkgs.nixlore.dev>
In-Reply-To: <171021@nixpkgs.nixlore.dev>
References: <171021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171021#issuecomment-1113984309
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd probably have to move these to the network module if it exists because `boot.initrd.systemd.contents` doesn't merge directories so the derivation with the .link files would conflict with the one carrying the .network files :/
