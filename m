From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Sun, 19 Dec 2021 23:51:01 +0000
Message-ID: <146084.c997486151@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-997486151
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica It looks as if one cannot ask for a different version of QEMU to be used for their test. So if there is an issue with QEMU that causes a test to fail, that cannot be fixed by simply locking the QEMU version within a test. At least, I cannot find any existing examples of doing this, so we may have to write some new code, or maybe QEMU should have versions in Nixpkgs like `qemu_6_1` and `qemu_6_0`.
