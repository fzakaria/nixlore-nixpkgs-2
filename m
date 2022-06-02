From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailman module is broken in 22.05
Date: Thu, 02 Jun 2022 03:47:41 +0000
Message-ID: <175886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175886
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The module is simply broken in 22.05.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set `services.mailman.enable = true;`
2. Build
3. Error `error: Please use pkgs.mailman`

### Expected behavior

It should build.

### Additional context

Probably need to cherry-pick https://github.com/NixOS/nixpkgs/commit/72a14ea563a3f5bf85db659349a533fe75a8b0ce

### Metadata
NixOS version 22.05.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175886
