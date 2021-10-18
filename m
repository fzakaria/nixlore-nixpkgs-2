From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Mon, 18 Oct 2021 16:55:17 +0000
Message-ID: <133189.c945971927@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-945971927
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for the `wifi` module. Needs some more relaxing, likely `AF_NETLINK` in this case.

> level=error ts=2021-10-18T16:54:24.939Z caller=collector.go:169 msg="collector failed" name=wifi duration_seconds=5.97e-05 err="failed to access wifi data: socket: address family not supported by protocol
