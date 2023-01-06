From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musl: apply patch to fix behaviour of strverscmp(3)
Date: Fri, 06 Jan 2023 13:54:57 +0000
Message-ID: <209312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209312
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This behaviour is important to at test suites of pkgsStatic.gsasl,
maybe to something else.

Closes: #209256

maintainers: @rbvermaa @relrod @SuperSandro2000
build log on x86_64 NixOS: https://gist.github.com/09e459e834c8a9cee69ef2851b4c08ff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209312
base-commit: 04b1b3cb4c701c550bef4caaa5c11026af8fce33
