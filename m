From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/switch-to-configuration: fix installBootLoader escaping
Date: Mon, 14 Mar 2022 01:15:33 +0000
Message-ID: <164060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164060
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a quoted heredoc to inject installBootLoader safely into the script, and restore the previous invocation of `system` with a single argument so that shell commands keep working.

See https://github.com/NixOS/nixpkgs/pull/163069#issuecomment-1066209601, cc @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164060
base-commit: 8335e40dfdbe118381dae4ef154f38509b1d8b21
