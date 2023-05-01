From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 00:24:34 +0000
Message-ID: <229204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Revert "python3.pkgs.jinja2: don't build offline documentation by default"
- python3.pkgs.jinja2: make sure python files are installed

I did rebuilt systemd locally, should be good now. Solution is not exactly elegant, better ways to make pip do right thing are welcome.

@happysalada @Ma27 @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229204
base-commit: 0fe0497793854a99465c8fbe02f5a400d534a298
