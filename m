From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 4.1.2 -> 4.1.3
Date: Tue, 15 Feb 2022 07:53:27 +0000
Message-ID: <160066.r882583872@nixpkgs.nixlore.dev>
In-Reply-To: <160066@nixpkgs.nixlore.dev>
References: <160066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160066#pullrequestreview-882583872
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/160066#issuecomment-1039956968)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-160066]$ ./results/gotop/bin/gotop -h
Usage of gotop:
        A terminal based graphical activity monitor, inspired by gtop and vtop
Options:
  --remote-name=        Remote: name of remote gotop
  --remote-url=         Remote: URL of remote gotop
[...]
```

Change looks good to me. TUI works.
