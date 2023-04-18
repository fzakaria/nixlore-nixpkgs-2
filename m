From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mbrola: split language data
Date: Tue, 18 Apr 2023 14:47:32 +0000
Message-ID: <226869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226869
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the package downloads data for all languages (>600MB), but the user might only need one.

Can we make the package multi-output and have every language in one output?
Then we can have aliases for mbrola with one language and one with all.

Having only english in default package would help with https://github.com/NixOS/nixpkgs/issues/207204.
But what would be the workflow for users who want a different language in e.g. okular?

cc @wamserma might be interested to look into this, as follow-up to https://github.com/NixOS/nixpkgs/pull/219898?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226869
