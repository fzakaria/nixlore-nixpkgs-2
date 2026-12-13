From: "MadGQL" <MadGQL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aria2: fix aria2 module listen-port and firewall settings
Date: Sun, 13 Dec 2026 19:48:56 +0000
Message-ID: <600585.c7679179429@nixpkgs.nixlore.dev>
In-Reply-To: <600585@nixpkgs.nixlore.dev>
References: <600585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600585#issuecomment-7679179429
X-GitHub-Login: MadGQL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is wrongly defined for `listen-port`?

"listen-port" is actually the TCP port for BitTorrent download, "dht-listen-port" is the real UDP port for DHT.
