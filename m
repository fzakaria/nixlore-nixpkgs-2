From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuxguitar seems to need old jdk and swt
Date: Sun, 06 Jun 2021 11:45:18 +0000
Message-ID: <125945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125945
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuxguitar stalls on 21.05 without drawing the GUI with a whole bunch of error message in the terminal.

overriding to swt_jdk8 and jdk8 fixes the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125945
