From: "64z3r" <64z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV when trying to open unstable VSCode/VSCodium in conda-shell environment
Date: Tue, 01 Nov 2022 10:54:12 +0000
Message-ID: <198829.c1298349492@nixpkgs.nixlore.dev>
In-Reply-To: <198829@nixpkgs.nixlore.dev>
References: <198829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198829#issuecomment-1298349492
X-GitHub-Login: 64z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.wiki/wiki/Python#conda

After installation you need to enter the shell with 'conda-shell' (alternatively with option '-c _[your-default-shell]_'; an fhs environment for conda), call 'conda-install' and conda might also ask you to run 'conda init _[your-default-shell]_' to update your shell config/init script. After that just call 'codium .' (or 'code .'; both will segfault).
