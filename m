From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsmon: 1.8.2 -> 1.8.4
Date: Thu, 17 Jun 2021 13:13:38 +0000
Message-ID: <127197.r686291204@nixpkgs.nixlore.dev>
In-Reply-To: <127197@nixpkgs.nixlore.dev>
References: <127197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127197#pullrequestreview-686291204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127197#issuecomment-863215267)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127197]$ sudo ./results/fsmon/bin/fsmon /home/fab/nixpkgs | head
STAT 1000 /proc/1396/task
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/maintainers/scripts/haskell
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/maintainers/scripts
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/maintainers
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/tmp/.htmltest
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/tmp
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/nixos/maintainers/scripts/azure-new/examples/basic
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/nixos/maintainers/scripts/azure-new/examples
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/nixos/maintainers/scripts/azure-new
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/nixos/maintainers/scripts/ec2
FSE_CLOSE	1396	"systemd"	/home/fabaff/nixpkgs/nixos/maintainers/scripts/azure
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
