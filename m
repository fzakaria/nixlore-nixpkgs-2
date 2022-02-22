From: "fbegyn" <fbegyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables with flow offload referencing VLAN network interfaces starts too early
Date: Tue, 22 Feb 2022 23:47:51 +0000
Message-ID: <141802.c1048318720@nixpkgs.nixlore.dev>
In-Reply-To: <141802@nixpkgs.nixlore.dev>
References: <141802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141802#issuecomment-1048318720
X-GitHub-Login: fbegyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. This also happens when using a `services.pppd` interface in the `nftables` configuration (since the existance of a `ppp0` interface is no certainty).
