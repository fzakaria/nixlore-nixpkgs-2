From: "jsalgado78" <jsalgado78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Wed, 08 Nov 2023 15:23:27 +0000
Message-ID: <231038.c1802112748@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1802112748
X-GitHub-Login: jsalgado78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with openfortivpn & ppp 2.5.0, under Fedora 39. This workaround works fine

> same problem with openfortigui & ppp 2.5.0, under gentoo **all resolved** adding into /etc/ppp/options:
> 
> ipcp-accept-remote plugin /lib64/pppd/2.5.0/pppoe.so
