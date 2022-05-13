From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "coq propagate ocamlBuildInputs"
Date: Fri, 13 May 2022 04:48:35 +0000
Message-ID: <172806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172806
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#161977

I’ve merged that PR too hastily. It broke `why3` and probably other things. I believe it is safer to revert it and then properly testing it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172806
base-commit: 0ba57d89cab02990480576a0696b668136ace660
