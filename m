From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debugpy shouldn't depend on gdb on aarch64-darwin
Date: Sat, 21 Jan 2023 03:13:06 +0000
Message-ID: <211763.c1399162877@nixpkgs.nixlore.dev>
In-Reply-To: <211763@nixpkgs.nixlore.dev>
References: <211763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211763#issuecomment-1399162877
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdb is necessary for attaching to an already running process, but we can just gate this support by a flag and default it to false for aarch64-darwin (since it's not essential for using debugpy in most cases)
