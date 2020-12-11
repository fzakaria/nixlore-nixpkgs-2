From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZnapZend throws internal error when attempting to send snapshots since 20.09
Date: Fri, 11 Dec 2020 15:11:36 +0000
Message-ID: <106662.c743249123@nixpkgs.nixlore.dev>
In-Reply-To: <106662@nixpkgs.nixlore.dev>
References: <106662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106662#issuecomment-743249123
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> This sounds like an upstream issue. Try using e.g. `znapzend --runonce=datapool` to reproduce the problem without involvement of the NixOS module.

It shows similar behavior, but does not print an error message to stdout when called with `--logto=syscall::daemon`. I have opened an issue at https://github.com/oetiker/znapzend/issues/534
