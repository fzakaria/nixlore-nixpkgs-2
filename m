From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honggfuzz: 2.3.1 -> 2.4
Date: Thu, 25 Feb 2021 12:18:04 +0000
Message-ID: <114341.r598502129@nixpkgs.nixlore.dev>
In-Reply-To: <114341@nixpkgs.nixlore.dev>
References: <114341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114341#pullrequestreview-598502129
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114341#issuecomment-785853431)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114341]$ ./results/honggfuzz/bin/honggfuzz -h
Usage: ./results/honggfuzz/bin/honggfuzz [options] -- path_to_command [args]
Options:
 --help|-h 
        Help plz..
 --input|-i VALUE
        Path to a directory containing initial file corpus
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
