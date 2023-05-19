From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cbqn: 0.2.0 -> 0.3.0
Date: Fri, 19 May 2023 11:49:06 +0000
Message-ID: <232821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232821
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Singeli is now enabled by default for `o3` builds in upstream, thus we need to always have `build/singeliLocal` present.

`mbqn-source` is needed for the installCheckPhase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232821
base-commit: 68c1807f3c523788b5ce58879ec67ed9c43022d6
