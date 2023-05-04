From: "mcnesium" <mcnesium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix ambiguous unicode characters
Date: Thu, 04 May 2023 10:52:17 +0000
Message-ID: <229874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229874
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitea/Forgejo (rightly) complains about ambiguous Unicode characters in the config file:

https://user-images.githubusercontent.com/476060/236175294-c6d8cb50-074e-444f-a169-cf47a14bc7fd.png

This PR fixes them in the template already.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229874
base-commit: 9cb6069defacb37a565c0a1a0e74806efe7c08ca
