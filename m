From: "dventura" <dventura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Mon, 11 Sep 2023 12:06:34 +0000
Message-ID: <231038.c1713745867@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1713745867
X-GitHub-Login: dventura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem with openfortigui & ppp 2.5.0, under gentoo
**all resolved** adding into /etc/ppp/options:

ipcp-accept-remote
plugin /lib64/pppd/2.5.0/pppoe.so
