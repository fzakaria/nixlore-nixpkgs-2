From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 17:34:57 +0000
Message-ID: <258571.c1743458595@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743458595
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if that's still an issue, but you may want to check for this.

Not sure exactly how to test for this issue. It seems that running `systemd-run -t --wait bash` and trying `systemctl daemon-reload` or `systemctl daemon-reexec` doesn't cause the `systemd-run` shell to die, but maybe there is a better way to test this.
