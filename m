From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/zfs-replication:_expected_"=C3=A2lz4c=C3=A2"_command_?= =?utf-8?q?missing?=
Date: Fri, 19 Jun 2020 20:48:04 +0000
Message-ID: <91122.c646855035@nixpkgs.nixlore.dev>
In-Reply-To: <91122@nixpkgs.nixlore.dev>
References: <91122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91122#issuecomment-646855035
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was it: installing `lz4` fixed it; a snaphot is currently being transmitted. A note about `lz4` being expected should probably be added to the documentation of `zfs.autoReplication.host`.
