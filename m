From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 09 May 2023 04:03:38 +0000
Message-ID: <229476.c1539363256@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1539363256
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

going through https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/log/?h=linux-6.1.y
manually building system using the kernel version, rebooting, and running `nix build .#xivlauncher` on master
Progress so far:
```
13 days	mm/mmap: regression fix for unmapped_area{_topdown}	Liam R. Howlett	1	-5/+43 BAD
13 days	mm: page_alloc: skip regions with hugetlbfs pages when allocating 1G pages	Mel Gorman	1	-0/+3
13 days	mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()	Alexander Potapenko	3	-19/+34
13 days	mm: kmsan: handle alloc failures in kmsan_ioremap_page_range()	Alexander Potapenko	3	-19/+59
13 days	mm/huge_memory.c: warn with pr_warn_ratelimited instead of VM_WARN_ON_ONCE_FOLIO	Naoya Horiguchi	1	-2/+3
13 days	mm/khugepaged: check again on anon uffd-wp during isolation	Peter Xu	1	-0/+4
13 days	mm/userfaultfd: fix uffd-wp handling for THP migration entries	David Hildenbrand	1	-2/+12 GOOD
```
