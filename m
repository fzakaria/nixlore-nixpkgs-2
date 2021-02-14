From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sun, 14 Feb 2021 11:05:22 +0000
Message-ID: <112891.c778761980@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778761980
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh, could you share your rust version of `setup-etc.pl`? I tried to estimate the effects on performance and implementation complexity of the "mutable `/etc/systemd/system`" approach, but I couldn't figure out the Perl source in a reasonable amount of time.
