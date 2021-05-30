From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: qemu-5.2.0: 7 advisories [8.2]
Date: Sun, 30 May 2021 12:19:57 +0000
Message-ID: <124667.c850991188@nixpkgs.nixlore.dev>
In-Reply-To: <124667@nixpkgs.nixlore.dev>
References: <124667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124667#issuecomment-850991188
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2021-3507 has no fix yet

CVE-2021-20203, the report came with a patch, which qemu don't seem to have merged: https://gitlab.com/qemu-project/qemu/-/issues/308. Given that NVD classed it as LOW, I'm not going to apply a not-in-master patch to fix it.
