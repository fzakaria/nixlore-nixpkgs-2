From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 3.1.0 -> 4.0.1
Date: Fri, 19 Mar 2021 18:25:06 +0000
Message-ID: <116848.r616686459@nixpkgs.nixlore.dev>
In-Reply-To: <116848@nixpkgs.nixlore.dev>
References: <116848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116848#pullrequestreview-616686459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116848#issuecomment-803024419)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116848]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org
[...]
monitoring.nixos.org
www-test.nixos.org
ssl.nixos.org
cache.ngi0.nixos.org
weekly.nixos.org
tarballs-test.nixos.org
channels.nixos.org
www.nixos.org

Job finished in 5 seconds.
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
