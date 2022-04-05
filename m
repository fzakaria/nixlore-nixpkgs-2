From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeskeyfind: init at 1.0
Date: Tue, 05 Apr 2022 07:36:30 +0000
Message-ID: <166420.r931405478@nixpkgs.nixlore.dev>
In-Reply-To: <166420@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420#pullrequestreview-931405478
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/166420#issuecomment-1088362854)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...$ ./results/aeskeyfind/bin/aeskeyfind 
Usage: aeskeyfind [OPTION]... MEMORY-IMAGE
Locates scheduled 128-bit and 256-bit AES keys in MEMORY-IMAGE.

	-v		verbose output -- prints the extended keys and 
			the constraints on the rows of the key schedule
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
