From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: links from manuals to source code
Date: Wed, 13 Jul 2022 09:28:17 +0000
Message-ID: <184982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184982
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the source code is the single source of truth, and oftentimes the only one.
manuals should link to the source code, where appropriate, for better discoverability of implementation.

it should help advanced users solve problems and ease onboarding of potential contributors.

- proposal:
  - use GitHub URLs to commit hashes and specific lines until further notice
    - commits may be different and have to be updated manually for changes
      - still better than pointing to code that changed
    - example and prior discussion: https://github.com/NixOS/nixpkgs/pull/121015
  - build infrastructure to use custom syntax such as `./path/to/file#L123-456`
    - render HTML to convert to GitHub URL pointing to commit hash of built revision
    - check for correctness
      - at least that files and lines actually exist
      - even better compare contents between builds somehow

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184982
