From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2: Should it get knownVulnerabilities tag like openssl-1.0.2?
Date: Mon, 26 Apr 2021 06:17:08 +0000
Message-ID: <120693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120693
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there's no knownVulnerabilities tag on python2 and patches are backported.

Still, it might make sense to include a knownVulnerabilities tag warning people of the discontinued support, just [as was done with an old openssl version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/default.nix#L183).

Additionally it requires people to specifically "opt-in" to python2 by adding the warning, as it needs to be skipped with a flag. This would notify people that may have not been aware they still have a python2 dependency in their system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120693
