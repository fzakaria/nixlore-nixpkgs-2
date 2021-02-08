From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 4.10 -> 4.11
Date: Mon, 08 Feb 2021 15:23:28 +0000
Message-ID: <112400.r585613816@nixpkgs.nixlore.dev>
In-Reply-To: <112400@nixpkgs.nixlore.dev>
References: <112400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112400#pullrequestreview-585613816
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112400#issuecomment-775223544)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112400]$ ./results/lxd/bin/lxc --version
4.11
...ew/pr-112400]$ sudo ./results/lxd/bin/lxd
WARN[02-08|16:22:09] AppArmor support has been disabled because of lack of kernel support 
WARN[02-08|16:22:09]  - Couldn't find the CGroup CPU controller, CPU time limits will be ignored 
WARN[02-08|16:22:09]  - Couldn't find the CGroup CPUacct controller, CPU accounting will not be available 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
