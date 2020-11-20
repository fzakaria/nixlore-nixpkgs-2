From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Fri, 20 Nov 2020 16:57:31 +0000
Message-ID: <91944.c731284875@nixpkgs.nixlore.dev>
In-Reply-To: <91944@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#issuecomment-731284875
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if all the tests pass and at least one or two people have tested this branch out, actually updating from `mariadb-10.4.x` to see the upgrade runs smoothly this should be good to go. Of course our release notes should **always** mention the need for the sysadmin to explicitly run `mysql_upgrade` on major version bumps because as a distro we do not take care of that automatically.
