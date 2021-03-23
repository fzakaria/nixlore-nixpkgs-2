From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zabbix: 3.0.31 -> 3.0.32, 4.0.26 -> 4.0.29, 5.0.5 -> 5.0.9
Date: Tue, 23 Mar 2021 02:07:48 +0000
Message-ID: <117304.c804528313@nixpkgs.nixlore.dev>
In-Reply-To: <117304@nixpkgs.nixlore.dev>
References: <117304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117304#issuecomment-804528313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117304` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- zabbix.agent (zabbix50.agent)
- zabbix.proxy-mysql (zabbix50.proxy-mysql)
- zabbix.proxy-pgsql (zabbix50.proxy-pgsql)
- zabbix.proxy-sqlite (zabbix50.proxy-sqlite)
- zabbix.server (zabbix.server-pgsql ,zabbix50.server ,zabbix50.server-pgsql)
- zabbix.server-mysql (zabbix50.server-mysql)
- zabbix.web (zabbix50.web)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zabbix.agent:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/zabbix/agent.nix:34:7:
```
   |
34 |       license = licenses.gpl2;
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
