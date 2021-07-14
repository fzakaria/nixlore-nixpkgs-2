From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root coredumps warn "Cannot resolve systemd-coredump user"
Date: Wed, 14 Jul 2021 21:19:05 +0000
Message-ID: <120803.c880217240@nixpkgs.nixlore.dev>
In-Reply-To: <120803@nixpkgs.nixlore.dev>
References: <120803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120803#issuecomment-880217240
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also observing this problem, both sshd dumping core and the systemd-coredump error when it happens. I can also reproduce it with `timeout -s ABRT 1s cat` as root.
