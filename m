From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] percona-xtrabackup_8_0: 8.0.29-22 -> 8.0.34-29
Date: Wed, 04 Oct 2023 20:22:15 +0000
Message-ID: <259055.c1747583663@nixpkgs.nixlore.dev>
In-Reply-To: <259055@nixpkgs.nixlore.dev>
References: <259055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259055#issuecomment-1747583663
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break evaluation, as `lib.teams.flyingcircus` is not defined in 23.05. @dpausp: please create a manual backport without that change
