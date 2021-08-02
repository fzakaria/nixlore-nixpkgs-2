From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.1.22 -> 6.1.26
Date: Mon, 02 Aug 2021 10:12:29 +0000
Message-ID: <132223.c890903738@nixpkgs.nixlore.dev>
In-Reply-To: <132223@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223#issuecomment-890903738
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> http://ix.io/3uMg , the other failures are identical.

Could this line be the issue in your case?

```
qemu-i386: Unable to reserve 0xfffff000 bytes of virtual address space at 0x1000 (Success) for use as guest address space (check yourvirtual memory ulimit setting, min_mmap_addr or reserve less using -R option)
```
