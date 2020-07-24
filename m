From: "Philip Potter" <philip.potter@digital.cabinet-office.gov.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-agent: fix on darwin
Date: Fri, 24 Jul 2020 13:58:11 +0000
Message-ID: <93769.patch.df82f41d2a7f@nixpkgs.nixlore.dev>
In-Reply-To: <93769@nixpkgs.nixlore.dev>
References: <93769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93769/commits/df82f41d2a7f424911edd496c98d680fdfa21f5d
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mea culpa: in #92936, I did originally test on macOS but I forgot to
retest after adding the piv-go patch.  Unfortunately, the piv-go patch
is broken on macOS (but fortunately it is unnecessary).
---
[nixlore: this commit changes 22218 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/df82f41d2a7f424911edd496c98d680fdfa21f5d.patch
