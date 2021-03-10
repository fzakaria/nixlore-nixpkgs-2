From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: 7.2 -> 8.0
Date: Wed, 10 Mar 2021 07:23:49 +0000
Message-ID: <115638.r608397100@nixpkgs.nixlore.dev>
In-Reply-To: <115638@nixpkgs.nixlore.dev>
References: <115638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115638#pullrequestreview-608397100
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115638#issuecomment-795012250)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-115638]$ ./results/tab/bin/tab -h
Usage: tab [-i inputdata_file] [-f expression_file] [-t N] [-r random seed] [-s] [-v|-vv|-vvv] [-h section] <expressions...>
  -i:   read data from this file instead of stdin.
  -f:   prepend code from this file to <expressions...>
  -r:   use a specific random seed.
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
