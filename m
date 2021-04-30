From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.14.0 -> 0.14.1
Date: Fri, 30 Apr 2021 07:38:02 +0000
Message-ID: <121239.r648959315@nixpkgs.nixlore.dev>
In-Reply-To: <121239@nixpkgs.nixlore.dev>
References: <121239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121239#pullrequestreview-648959315
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121239#issuecomment-829905339)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-121239]$ ./results/cargo-audit/bin/cargo-audit 
cargo-audit 0.14.1
Tony Arcieri <bascule@gmail.com>
Audit Cargo.lock for crates with security vulnerabilities
[...]                
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
