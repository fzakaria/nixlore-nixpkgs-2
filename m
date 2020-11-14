From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Sat, 14 Nov 2020 08:57:37 +0000
Message-ID: <97028.r530564822@nixpkgs.nixlore.dev>
In-Reply-To: <97028@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#pullrequestreview-530564822
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Noticed ofBorg failures last-minute. Looks like you moved the `-unstable` part into `pname`, which then made the `repo` wrong. So nix cannot find the source tarball anymore. (@kisik21 you see? :P)
