From: "vwxyzjn" <vwxyzjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: cannot open terminal (posix_spawn failed: Permission denied)
Date: Fri, 19 Sep 2025 15:13:51 +0000
Message-ID: <214617.c3312593338@nixpkgs.nixlore.dev>
In-Reply-To: <214617@nixpkgs.nixlore.dev>
References: <214617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214617#issuecomment-3312593338
X-GitHub-Login: vwxyzjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working with `sudo sysctl -w kern.tty.ptmx_max=768` for macos. See https://stackoverflow.com/a/76927411/6611317
