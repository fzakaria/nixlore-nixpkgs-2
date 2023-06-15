From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gtk3_3.24.37_=E2=86=92_3.24.38?=
Date: Thu, 15 Jun 2023 00:37:02 +0000
Message-ID: <237452.c1592164637@nixpkgs.nixlore.dev>
In-Reply-To: <237452@nixpkgs.nixlore.dev>
References: <237452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237452#issuecomment-1592164637
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't see this version-bump

https://github.com/NixOS/nixpkgs/commit/eb9d4dbe5c35febbe1e2c1118acfb7c279d58900 ([PR tracker](https://nixpk.gs/pr-tracker.html?pr=236817)), I usually just directly browse e.g. https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/gtk/3.x.nix to look for version...

> nor a PR for it

It's #236817, I have the (bad) habit of batching updates for the same desktop in one PR since I do the testing in batches, so I would expect it hard to find the corresponding PR... When I don't mention package name or attr path in title [I usually use](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+updates+in%3Atitle+author%3Abobby285271) `xxx updates` or `xxx updates YYYY-MM-DD` (if I am doing it frequent)

---

I haven't done the backport yet, I guess I can take a look after the bump is in unstable channel for a while
