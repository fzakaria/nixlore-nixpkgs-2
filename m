From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables with flow offload referencing VLAN network interfaces starts too early
Date: Sun, 10 Dec 2023 13:22:00 +0000
Message-ID: <141802.c1848964360@nixpkgs.nixlore.dev>
In-Reply-To: <141802@nixpkgs.nixlore.dev>
References: <141802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141802#issuecomment-1848964360
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other possible solution could be to add the flow offload with a separate service after the necessary interfaces are up.
Since flow offload is just a nice to have optimisation its failure is not critical.
