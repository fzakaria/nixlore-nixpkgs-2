From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autoPatchelfHook: Add support for single files
Date: Tue, 30 May 2023 12:24:55 +0000
Message-ID: <234994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234994
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase of #166118
 
In short, autoPatchelf script now accepts files as input, allowing to autoPatchelf individual files when the old "entire folder" behavior was not precise enough.
 
This patch seemed unneeded since https://github.com/NixOS/nixpkgs/issues/166086 was fixed in a different way, but it is there and I would like to merge it instead of letting it rot. It turns out some may find it useful.
 
That being said, the nature of autoPatchelfHook is to run on everything, specifying single files should be extremely rare.
 
 Closes #166118

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234994
base-commit: 7443b1efc50066bc1ec8d6aa73b3ebfcdd27a3fe
