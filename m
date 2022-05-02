From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-motion: 2018-04-09 -> 1.1.0
Date: Mon, 02 May 2022 19:51:22 +0000
Message-ID: <171271.r959494395@nixpkgs.nixlore.dev>
In-Reply-To: <171271@nixpkgs.nixlore.dev>
References: <171271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171271#pullrequestreview-959494395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/171271#issuecomment-1115295881)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...review/pr-171271]$ ./results/go-motion/bin/motion -h
Usage of ./results/go-motion/bin/motion:
  -dir string
    	Directory to be parsed
  -file string
    	Filename to be parsed
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
