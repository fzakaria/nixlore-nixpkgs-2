From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Thu, 13 Aug 2020 10:38:10 +0000
Message-ID: <94315.c673402072@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673402072
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to close this issue. I do now believe that these are actually only temporary breakages due to the combination of breaking changes in the last glibc update and impurities introduced via `/run/opengl-driver/`.

Some other relevant notes:
- https://discourse.nixos.org/t/opengl-unusable-on-my-machine/8192/3?u=primeos
- https://discourse.nixos.org/t/nixos-rebuild-fails-because-bash-is-broken-dependency-issue-in-libpthread-so-0-undefined-symbol-nanosleep-nocancel/8494/3?u=primeos

Feel free to comment/reopen (or open a new issue) if you get different errors.

(**Edit:** And AFAIK there is unfortunately no good option to avoid these temporary breakages when mixing Nixpkgs revisions.)
