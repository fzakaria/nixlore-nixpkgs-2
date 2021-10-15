From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request to Remove GraalVM8
Date: Fri, 15 Oct 2021 20:56:50 +0000
Message-ID: <141805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141805
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraalVM8 requires `mercurial_4` which requires `hg-git` which is broken in Python2.
As I'm attempting to clean-up Python 2 packages at #141794 .
Would be nice having it removed as it seems to be no longer used. And it would unblock removing `mercurial_4` and `hg-git`.

@hlolli @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141805
