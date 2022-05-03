From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Replace "rm" call with "git rm"
Date: Tue, 03 May 2022 11:38:28 +0000
Message-ID: <171389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171389
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`git rm` should always be preferred over "normal" `rm`.

Fixes #116475

@davidak as author of #116475
@FRidh, @samueldr and @siraben as reviewers of #116475

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171389
base-commit: d33eace057c830a5c1b43914d1e4287f7db605bb
