From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There is no way to permanently enable accessibility options for GDM (large text, cursors size, etc)
Date: Mon, 13 Sep 2021 09:41:13 +0000
Message-ID: <137635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137635
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently accessibility options set in GDM UI are being reset after every system rebuild.

Some accessibility options (like cursors size) can't be even switched through the UI so there is literally no way to set them, because `/etc` is immutable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137635
