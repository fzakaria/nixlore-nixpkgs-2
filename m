From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mariadb: 10.5.11 -> 10.6.3, mariadb-galera: 26.4.8 -> 26.4.9, libmysqlclient: 3.1.13 -> 3.2.3
Date: Sat, 07 Aug 2021 11:45:26 +0000
Message-ID: <132916.c894643918@nixpkgs.nixlore.dev>
In-Reply-To: <132916@nixpkgs.nixlore.dev>
References: <132916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132916#issuecomment-894643918
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse this seems to break the `automysqlbackup` test. Any ideas why a mariadb bump might do that?

@Izorkin maybe, although I think linking to the upstream changelog should be enough.
