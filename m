From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnucash_4.12_=E2=86=92_4.14_(or_5.0)?=
Date: Tue, 02 May 2023 15:10:18 +0000
Message-ID: <228513.c1531650767@nixpkgs.nixlore.dev>
In-Reply-To: <228513@nixpkgs.nixlore.dev>
References: <228513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228513#issuecomment-1531650767
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.x vs 5.x? Both?

[According to repology](https://repology.org/project/gnucash/versions), I believe keeping just one of them is okay. Probably need to check if 5.x contains any breaking changes since [breaking changes are restricted in May](https://github.com/NixOS/nixpkgs/issues/223562) I think (and looks like `master` is now affected).

> What to do with https://github.com/NixOS/nixpkgs/commit/9c724505fa2037a7bd3192ef20aa0035a78e63f5?

Just drop the patches which are included in the new release.
