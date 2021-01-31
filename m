From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-prober: 1.77 -> 1.78
Date: Sun, 31 Jan 2021 09:11:11 +0000
Message-ID: <111363.r579871952@nixpkgs.nixlore.dev>
In-Reply-To: <111363@nixpkgs.nixlore.dev>
References: <111363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111363#pullrequestreview-579871952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111363#issuecomment-770350739)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111363]$ sudo ./results/os-prober/bin/os-prober 
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/block*[0-9]: not a block device
lsblk: /dev/mapper/devices*[0-9]: not a block device
lsblk: /dev/mapper/found*[0-9]: not a block device
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
