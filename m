From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Sat, 26 Aug 2023 20:00:02 +0000
Message-ID: <242371.r1597041638@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#pullrequestreview-1597041638
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems like an overly heavy way to do it, especially since the flag just configures the default value. From what I can tell, openvpn3 supports systemd-resolved out of the box, but it needs to be configured.

From what I can tell, openvpn3 CLI has a config file:
https://github.com/OpenVPN/openvpn3-linux/blob/v20/docs/man/openvpn3-service-netcfg.8.rst.in#L139
We could probably have an option to manage it declaratively.
