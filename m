From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 10:38:46 +0000
Message-ID: <231038.c1620000988@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620000988
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding `ipcp-accept-remote` to `/etc/ppp/options` doesn't seem to be solving it for me.
Now I no longer get the `Peer refused to agree to his IP address` error, but the `Can't execute /etc/ppp/ip-up: Permission denied` error.

Downgrading to ppp 2.4.9 isn't an option since the build time is immense.

How do I apply the `support-ppp-2.5.0.patch`?
