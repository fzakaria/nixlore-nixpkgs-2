From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.0.0 -> 2.1.0
Date: Tue, 05 Jan 2021 08:34:11 +0000
Message-ID: <108458.r561595878@nixpkgs.nixlore.dev>
In-Reply-To: <108458@nixpkgs.nixlore.dev>
References: <108458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108458#pullrequestreview-561595878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/108458#issuecomment-754486418)
- [x] executables tested on x86_64

```bash
$ ./gdu -h
Usage of ./gdu:
  -ignore-dir string
        Absolute paths to ignore (separated by comma) (default "/proc,/dev,/sys,/run")
  -log-file string
        Path to a logfile (default "/dev/null")
  -no-color
        Do not use colorized output
  -v    Prints version
```

- [x] all depending packages build

Looks good to me

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
