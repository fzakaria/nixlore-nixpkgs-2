From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-motd: 0.2.1 -> 1.0.0
Date: Fri, 07 Oct 2022 11:27:20 +0000
Message-ID: <194805.r1134327032@nixpkgs.nixlore.dev>
In-Reply-To: <194805@nixpkgs.nixlore.dev>
References: <194805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194805#pullrequestreview-1134327032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/194805#issuecomment-1271468403)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-194805-1]$ ./results/rust-motd/bin/rust-motd
Config Error: Configuration file not found.
Make a copy of default config and either specify it as an arg or 
place it in a default location.  See ReadMe for details.
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
