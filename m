From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Wed, 09 Jun 2021 03:18:38 +0000
Message-ID: <122998.c857340241@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-857340241
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnjmnt4n that `ninja: fatal: posix_spawn: No such file or directory` is probably a sandboxing problem, you have no /bin/sh in your build environment (or well, that's what I have... execsnoop --fails ♥)
looks like #124372 / #124215 which is now fixed if you upgrade
