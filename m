From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bcc: Split manuals into own output
Date: Sun, 05 Jun 2022 10:55:01 +0000
Message-ID: <176370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176370
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should avoid manual cache/database rebuilds whenever tools alone
change.

Our bpftrace does the same already.

@ragge @mic92 @thoughtpolice @martinetd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176370
base-commit: 4e9d1ca3a423f47d588772c2dcda5db949e24e3f
