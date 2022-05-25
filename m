From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi-mirror: 4.2.0 -> 5.0.1
Date: Wed, 25 May 2022 15:44:10 +0000
Message-ID: <174489.r985056666@nixpkgs.nixlore.dev>
In-Reply-To: <174489@nixpkgs.nixlore.dev>
References: <174489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174489#pullrequestreview-985056666
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on x86_64-linux

1 package built:
pypi-mirror

```
[nix-shell:~/.cache/nixpkgs-review/pr-174489]$ pypi-mirror --help
usage: pypi-mirror [-h] [--print-traceback] CMD ...

positional arguments:
  CMD
    list             list packages
    download         download packages and their dependencies
    create           create the mirror
    delete           delete a package, use at your own risk!
    write-metadata   create metadata files
    query            query PyPI to retrieve the versions of a package

optional arguments:
  -h, --help         show this help message and exit
  --print-traceback  print traceback on error
```

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
