From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.2a > 3.3, add me as maintainer
Date: Wed, 01 Jun 2022 19:47:06 +0000
Message-ID: <175745.c1144064183@nixpkgs.nixlore.dev>
In-Reply-To: <175745@nixpkgs.nixlore.dev>
References: <175745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175745#issuecomment-1144064183
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, well your fork did not build on my machine because the patch didn't apply correctly.
```
error: builder for '/nix/store/58cj2y2jsq4xdlghdl8aa1iwvz8wk3cl-tmux-3.3.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/gq4glddn1qq7va5plv6f72jfzpvlcsjh-source
       > source root is source
       > patching sources
       > applying patch /nix/store/7ia8skws8wr1ckscapj8hqdna1wp4p7f-d0a2683120ec5a33163a14b0e1b39d208745968f.patch
       > patching file configure.ac
       > Hunk #1 FAILED at 160.
       > 1 out of 1 hunk FAILED -- saving rejects to file configure.ac.rej
```
tmux also did [say they applied it](https://github.com/tmux/tmux/pull/2755) fwiw
