From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payload-dumper-go: init at 1.2.2
Date: Mon, 13 Mar 2023 23:26:00 +0000
Message-ID: <221064.r1338110990@nixpkgs.nixlore.dev>
In-Reply-To: <221064@nixpkgs.nixlore.dev>
References: <221064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221064#pullrequestreview-1338110990
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/220897#issuecomment-1466813497)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-221064]$ ./results/payload-dumper-go/bin/payload-dumper-go 
Usage: ./results/payload-dumper-go/bin/payload-dumper-go [options] [inputfile]
  -c int
    	Number of multiple workers to extract (shorthand) (default 4)

[...]
```

Looks good to me.
