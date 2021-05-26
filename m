From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crackle: init at unstable-2020-12-13
Date: Wed, 26 May 2021 07:19:55 +0000
Message-ID: <124172.r668674015@nixpkgs.nixlore.dev>
In-Reply-To: <124172@nixpkgs.nixlore.dev>
References: <124172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124172#pullrequestreview-668674015
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124172#issuecomment-846614927)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124172]$ ./results/crackle/bin/crackle 
Usage: crackle -i <input.pcap> [-o <output.pcap>] [-l <ltk>] [-s]
Cracks Bluetooth Low Energy encryption (AKA Bluetooth Smart)

Major modes:  Crack TK // Decrypt with LTK
[...]           
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
