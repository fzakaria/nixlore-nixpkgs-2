From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varscan: 2.4.2 -> 2.4.4
Date: Tue, 05 Jan 2021 08:12:39 +0000
Message-ID: <108437.r561585480@nixpkgs.nixlore.dev>
In-Reply-To: <108437@nixpkgs.nixlore.dev>
References: <108437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108437#pullrequestreview-561585480
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build (see https://github.com/NixOS/nixpkgs/pull/108437#issuecomment-754476016)
- [x] executables tested on x86_64

```bash
$ ./varscan/bin/varscan 
VarScan v2.4.4

***NON-COMMERCIAL VERSION***

USAGE: java -jar VarScan.jar [COMMAND] [OPTIONS] 

COMMANDS:
        pileup2snp              Identify SNPs from a pileup file
        pileup2indel            Identify indels a pileup file
[...]
```

- [-] all depending packages build

Looks good to me

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
