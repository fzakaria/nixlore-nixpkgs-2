From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Package.mergedb: init at 0.1.1
Date: Wed, 06 Apr 2022 09:28:58 +0000
Message-ID: <167236.r933167362@nixpkgs.nixlore.dev>
In-Reply-To: <167236@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236#pullrequestreview-933167362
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/167236#issuecomment-1090053519)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
..ew/pr-167236-1]$ ./results/python310Packages.mergedb/bin/mergedb 
usage: mergedb [-h] [--output OUTPUT] [--version] [database_path] [function] [target]

MergeDB is a yaml hierarchical database that allows for customizable merging and inheritance patterns.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
