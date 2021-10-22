From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adns: explicitly disable parallel building
Date: Fri, 22 Oct 2021 08:43:59 +0000
Message-ID: <142549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142549
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing parallelism needs to get cross-header dependency right:
  https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51329

Let's disable parallelism on this package until upstream comes up
with a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142549
base-commit: 992ecc024f8eb68ee59eed8e347b738e43f5ebf0
