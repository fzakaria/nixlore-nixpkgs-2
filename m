From: "Not-a-true-statement" <Not-a-true-statement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scream does not compile with Jack support when enabled
Date: Mon, 03 Apr 2023 11:31:05 +0000
Message-ID: <224467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224467
X-GitHub-Login: Not-a-true-statement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Scream does not compile with jack support when it is explicitly enabled through an overlay.


@arcnmx @r-ryantm @AndersonTorres 

### Steps to reproduce

`
  nixpkgs.overlays = [
    (final: prev: {
      scream = prev.scream.override { jackSupport = true; };
    })
]
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224467
