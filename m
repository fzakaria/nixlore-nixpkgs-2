From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Mon, 16 Jan 2023 20:18:18 +0000
Message-ID: <210118.c1384515245@nixpkgs.nixlore.dev>
In-Reply-To: <210118@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#issuecomment-1384515245
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seem to break build on aarch64 for me.
>
> ```
> help2man: can't get `--help' info from libtoolize
> Try `--no-discard-stderr' if option outputs to stderr
> WARNING: 'help2man' is missing on your system.
>          You should only need it if you modified a dependency of a man page.
>          You may want to install the GNU Help2man package:
>          <https://www.gnu.org/software/help2man/>
> ```
>

which build is that from? libtool builds for me on e09153da00ecd2d32f643d8191e2485dcf3996be on aarch64-linux
