From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secretscanner: 20210214-42a38f9 -> 1.2.0
Date: Sat, 01 Jul 2023 10:50:13 +0000
Message-ID: <240885.r1508553192@nixpkgs.nixlore.dev>
In-Reply-To: <240885@nixpkgs.nixlore.dev>
References: <240885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240885#pullrequestreview-1508553192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/240885#issuecomment-1615834136)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-240885-1]$ ./results/secretscanner/bin/secretscanner -h
Initializing....
Usage of ./results/secretscanner/bin/secretscanner:
  -config-path value
    	Searches for config.yaml from given directory. If not set, tries to find it from SecretScanner binary's and current directory.  Can be specified multiple times.
  -container-id string
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
