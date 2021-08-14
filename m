From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Sat, 14 Aug 2021 13:10:16 +0000
Message-ID: <133189.c898892866@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-898892866
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Poking @mupdt @urbas for py-air-control-exporter, which has failing tests and therefore fails to build.

Fixed by https://github.com/NixOS/nixpkgs/pull/133247/commits/06a8b080e58d4394d750aa5d1cb42e4262ed7bf2. I just rebased this PR to include this fix.

OpenVPN exporter is still broken: `openvpn # [    6.935036] openvpn_exporter[801]: 2021/08/14 13:11:20 Failed to scrape showq socket: parsing time "2021-08-14 13:11:20" as "Mon Jan 2 15:04:05 2006": cannot parse "2021-08-14 13:11:20" as "Mon"`
