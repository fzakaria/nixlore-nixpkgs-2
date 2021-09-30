From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electrs: fix missing metrics feature
Date: Thu, 30 Sep 2021 12:26:12 +0000
Message-ID: <140030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140030
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/romanz/electrs/issues/517

#### Copy of commit msg
With electrs 0.9.0, option `--no-default-features` disables the `metrics`
feature, which brakes electrs option `--monitoring-addr`.

Fix this by removing `--no-default-features`, which is no longer needed
for dynamic linking in 0.9.0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140030
base-commit: 8346dc04b31bc4ade35bd15a72e6cc40c8ac2f73
