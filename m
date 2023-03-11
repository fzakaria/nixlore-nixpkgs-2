From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/kea: Test dhcp-ddns against knot
Date: Sat, 11 Mar 2023 21:13:39 +0000
Message-ID: <218126.c1465020482@nixpkgs.nixlore.dev>
In-Reply-To: <218126@nixpkgs.nixlore.dev>
References: <218126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218126#issuecomment-1465020482
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, at a quick glance, if it works.

But at least outside tests I wouldn't recommend `.local`, as it's reserved for a different protocol (mDNS).  As consequence, it might have problems passing through some places as DNS (e.g. through systemd-resolved).
