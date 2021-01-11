From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.1.0 -> 2.2.0
Date: Mon, 11 Jan 2021 21:09:45 +0000
Message-ID: <109045.r565740640@nixpkgs.nixlore.dev>
In-Reply-To: <109045@nixpkgs.nixlore.dev>
References: <109045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109045#pullrequestreview-565740640
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109045#issuecomment-758224271)
- [x] executables tested on x86_64

```bash
gdu/bin]$ ./gdu --help
Usage of ./gdu:
  -ignore-dir string
        Absolute paths to ignore (separated by comma) (default "/proc,/dev,/sys,/run")
  -log-file string
```

- [-] all depending packages build

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
