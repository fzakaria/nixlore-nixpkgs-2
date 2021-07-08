From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpg-tui: 0.6.2 -> 0.7.0
Date: Thu, 08 Jul 2021 06:45:23 +0000
Message-ID: <129604.r701693113@nixpkgs.nixlore.dev>
In-Reply-To: <129604@nixpkgs.nixlore.dev>
References: <129604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129604#pullrequestreview-701693113
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/129604#issuecomment-876175035)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-129604]$ ./results/gpg-tui/bin/gpg-tui 
failed to initialize clipboard: XcbConn(ClosedParseErr)
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
