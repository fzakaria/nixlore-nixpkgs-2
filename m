From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: 3.26.0 -> 3.27.0
Date: Sun, 28 Feb 2021 15:59:22 +0000
Message-ID: <114672.r600274224@nixpkgs.nixlore.dev>
In-Reply-To: <114672@nixpkgs.nixlore.dev>
References: <114672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114672#pullrequestreview-600274224
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114672#issuecomment-787474081)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114672]$ ./results/lean/bin/lean -h
Lean (version 3.27.0, Release)
Miscellaneous:
  --help -h          display this message
  --version -v       display version number
[...]
...ew/pr-114672]$ lean --server

{"message":"parse error - unexpected end of input","response":"error"}
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
