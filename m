From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CheckMeta does not work
Date: Tue, 13 Sep 2022 22:18:08 +0000
Message-ID: <191124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191124
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that meta attributes are actually never checked locally. I noticed that there is an undocumented attribute `config.checkMeta` which defaults to `false`, but even when setting it to true and adding obvious errors to a derivation I cannot get it to fail. Ideally, such an option should be enabled by default IMO.

Arbitrarily pinging @ckiee @Artturin @ncfavier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191124
