From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $language.withoutPackages
Date: Sat, 24 Jul 2021 12:49:19 +0000
Message-ID: <131334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131334
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be interesting to have `python.withoutPackages [ ... ]`, `perl.withoutPackages [ ... ]`

Similar to `.withPackages` in some sense, but removing the packages bundled into `python` and `perl` by default.

There are really tons of garbage: support for far-east languages (tens of megabytes), ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131334
