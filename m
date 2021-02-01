From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer: Increase memory allocated to the VM
Date: Mon, 01 Feb 2021 10:32:49 +0000
Message-ID: <111495.c770753373@nixpkgs.nixlore.dev>
In-Reply-To: <111495@nixpkgs.nixlore.dev>
References: <111495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111495#issuecomment-770753373
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem too important, but how's the i686 case for you?  I'm getting stuck on
```
vm-test-run-installer-luksroot-format1> boot-after-install: starting vm
```
both before and after this PR (and even if I increase it to 1024 as well).
