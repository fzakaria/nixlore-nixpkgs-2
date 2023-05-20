From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: speedtest_exporter
Date: Sat, 20 May 2023 18:37:52 +0000
Message-ID: <233062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233062
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current `pkgs.speedtest_exporter` points to an archived / read-only git repo: https://github.com/nlamirault/speedtest_exporter. (Also it miscalculates bandwidth numbers, compared to `speedtest-cli`.)

There's a ton of forks and re-implementations of prometheus speedtest exporter functionality, but in my quick search https://github.com/caarlos0/speedtest-exporter looked like good option.

CC @matthiasbeyer, @bryanasdev000, @urandom2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233062
