From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.server-mysql and zabbix.server-pgsql broken on master
Date: Sat, 15 Aug 2020 21:49:13 +0000
Message-ID: <95532.c674450499@nixpkgs.nixlore.dev>
In-Reply-To: <95532@nixpkgs.nixlore.dev>
References: <95532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95532#issuecomment-674450499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have double checked - both the `zabbix.server-pgsql` and `zabbix.server-mysql` packages from `master` compile on the `release-20.03` branch, so this isn't a change from `upstream` that directly caused it (maybe indirectly)... something happened in `nixpkgs` to cause this regression.

ping @mmahut and @PsyanticY as maintainers to take a look.
