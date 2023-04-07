From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: late-bind xdg-utils if broken
Date: Fri, 07 Apr 2023 07:25:11 +0000
Message-ID: <225114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225114
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-utils does not cross-compile.  Let's late-bind (using the runtime $PATH) in this scenario so a native-built xdg-utils can be used instead.

See also:
- https://github.com/NixOS/nixpkgs/pull/225112

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225114
base-commit: 12e08bd339ef5dbaabb4c892d0c7637c96bafe18
