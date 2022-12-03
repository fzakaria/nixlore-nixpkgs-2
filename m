From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /home to pathsNeededForBoot
Date: Sat, 03 Dec 2022 13:59:42 +0000
Message-ID: <203768.c1336166364@nixpkgs.nixlore.dev>
In-Reply-To: <203768@nixpkgs.nixlore.dev>
References: <203768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203768#issuecomment-1336166364
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking the code of the old initrd and the new systemd-based one, I conclude that it's possible to enlarge the initrd by adding utils to support the fs of /home, but it has nothing to do with the contents in /home.

Anyway, re-create #204290.
