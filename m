From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.13.1 -> 0.14.0
Date: Sat, 13 Mar 2021 22:43:54 +0000
Message-ID: <115905.r611643672@nixpkgs.nixlore.dev>
In-Reply-To: <115905@nixpkgs.nixlore.dev>
References: <115905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115905#pullrequestreview-611643672
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115905#issuecomment-798796946)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
..ew/pr-115905]$ ./results/cargo-audit/bin/cargo-audit -h
cargo-audit 0.14.0
[..]
...ew/pr-115905]$ ./results/cargo-audit/bin/cargo-audit audit
    Fetching advisory database from `https://github.com/RustSec/advisory-db.git`
      Loaded 263 security advisories (from /home/fab/.cargo/advisory-db)
    Updating crates.io index
^C
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
