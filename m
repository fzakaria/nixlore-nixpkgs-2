From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: try to better guess meta.mainProgram
Date: Fri, 02 Jun 2023 15:35:59 +0000
Message-ID: <235610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise nix will guess it from (p)name which contains "-wrapper".
Fixes #235585

###### Things done

There are no rebuilds, so most of usual checklist doesn't apply.  I tested `nix run .#gcc` for example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235610
base-commit: e534047e2d3bc52340edaf29dfec431aa1d66b13
