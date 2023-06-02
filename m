From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Fri, 02 Jun 2023 08:12:31 +0000
Message-ID: <231038.c1573336186@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1573336186
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Happened after upgrading from 22.11 to 23.05.

Both of the following workarounds worked for me:
1. Using overlay with `ppp` 2.4.9.
2. Adding `ipcp-accept-remote` to `/etc/ppp/options`.
