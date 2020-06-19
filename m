From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/zfs-replication:_expected_"=C3=A2lz4c=C3=A2"_command_?= =?utf-8?q?missing?=
Date: Fri, 19 Jun 2020 20:21:47 +0000
Message-ID: <91122.c646846870@nixpkgs.nixlore.dev>
In-Reply-To: <91122@nixpkgs.nixlore.dev>
References: <91122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91122#issuecomment-646846870
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance this looks like the remote host doesn't have lz4 in its path when root logs in.  Can you confirm this by starting an SSH session to that host as root and doing a whereis lz4?
