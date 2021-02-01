From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fwupd:_1.5.3_=E2=86=92_1.5.5?=
Date: Mon, 01 Feb 2021 22:22:16 +0000
Message-ID: <111607.r580819821@nixpkgs.nixlore.dev>
In-Reply-To: <111607@nixpkgs.nixlore.dev>
References: <111607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111607#pullrequestreview-580819821
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111607#issuecomment-771198456)
- [x] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111607]$ sudo ./results/fwupd/bin/fwupdate -l
system-firmware type, {42f29620-3d63-4f09-950b-9b7055570f28} version 65585 can be updated to any version above 65557
device-firmware type, {63451986-0c42-42db-9a18-342a8455ac68} version 3092057680 can be updated to any version above 0
device-firmware type, {ffaf3e12-a6ea-4352-851b-76c6455913c6} version 65550 can be updated to any version above 0
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
