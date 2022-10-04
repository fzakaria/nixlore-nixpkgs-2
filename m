From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Tue, 04 Oct 2022 21:53:20 +0000
Message-ID: <194208.c1267619732@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1267619732
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No blockers in ACME. Some nice to have PRs are outstanding but ready to merge:

- Lego client update to 4.9.0 #194302 which includes full support for CNAMEs.
- #191861 which resolves a random runtime increase during renewals and fixing HTTP-01 validation with the built-in web server.
- A small docs update #190052 correcting the DIY DNS-01 example.
