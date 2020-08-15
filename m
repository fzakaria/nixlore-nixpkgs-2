From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.server-mysql and zabbix.server-pgsql broken on master
Date: Sat, 15 Aug 2020 20:41:08 +0000
Message-ID: <95532.c674445144@nixpkgs.nixlore.dev>
In-Reply-To: <95532@nixpkgs.nixlore.dev>
References: <95532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95532#issuecomment-674445144
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removing the `--with-libxml2` configure flag allows for it to build, but I think that would be a regression in terms of server capabilities.

More proper fix would probably be to correct upstreams logic in how it finds libxml headers during configure
