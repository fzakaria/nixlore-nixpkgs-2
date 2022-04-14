From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 14 Apr 2022 03:37:39 +0000
Message-ID: <168413.c1098676980@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1098676980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg said:

```
help2man: can't get `--help' info from automake-1.16
Try `--no-discard-stderr' if option outputs to stderr
make: *** [Makefile:3743: doc/automake-1.16.1] Error 127
builder for '/nix/store/ny9apfxxwfz9lkzca961dlsq1mdn2bw8-automake-1.16.5.drv' failed with exit code 2
```

and yet on my own machine,

```
$ nix-build /nix/store/ny9apfxxwfz9lkzca961dlsq1mdn2bw8-automake-1.16.5.drv
/nix/store/8q6zv25b9ff461kd1yib0gqxsc44x2xs-automake-1.16.5
```

Huh.
