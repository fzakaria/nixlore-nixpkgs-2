From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Wed, 20 Sep 2023 10:05:34 +0000
Message-ID: <240918.c1727398116@nixpkgs.nixlore.dev>
In-Reply-To: <240918@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#issuecomment-1727398116
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'd probably just remove the networking.networkmanager.firewallBackendoption entirely, and keep the autodetection code in NetworkManager itself.

So it should only use nftables then (see other comment)? I'll edit that then
