From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkrootkit: 0.53 -> 0.54
Date: Tue, 19 Jan 2021 11:58:47 +0000
Message-ID: <109926.r571173901@nixpkgs.nixlore.dev>
In-Reply-To: <109926@nixpkgs.nixlore.dev>
References: <109926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109926#pullrequestreview-571173901
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109926#issuecomment-762772059)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-109926]$ sudo ./results/chkrootkit/bin/chkrootkit
ROOTDIR is `/'
Checking `amd'... not found
Checking `basename'... not infected
Checking `biff'... not found
Checking `chfn'... not found
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
