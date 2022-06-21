From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP: cudaPackages.cudatoolkit: split outputs
Date: Tue, 21 Jun 2022 12:51:19 +0000
Message-ID: <178439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178439
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Split outputs of `cudaPackages.cudatoolkit` so that the actual toolkit does not bring in dependencies of graphical/interactive apps (e.g. the debugging tools such as nsight) into the closure.

Note this is a work in progress

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178439
base-commit: ad67dba950cb510001a2496a6509a652daa5cb51
