From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: 1.1.5 -> 1.1.6
Date: Thu, 25 Feb 2021 14:26:35 +0000
Message-ID: <114337.r598619809@nixpkgs.nixlore.dev>
In-Reply-To: <114337@nixpkgs.nixlore.dev>
References: <114337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114337#pullrequestreview-598619809
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114337#issuecomment-785929061)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114337]$ ./results/ghq/bin/ghq -v
ghq version 1.1.6 (rev:HEAD)
...ew/pr-114337]$ ./results/ghq/bin/ghq create test
       git init
[...hint about master/main]
Initialized empty Git repository in /home/fab/ghq/github.com/fabaff/test/.git/
/home/pkg-test/ghq/github.com/fabaff/test
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
