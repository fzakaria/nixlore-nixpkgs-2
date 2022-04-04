From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: cannot handle cyclic dependencies
Date: Mon, 04 Apr 2022 20:00:55 +0000
Message-ID: <167226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167226
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest TeX Live has a cyclic dependency between two packages (`ctex` and `xecjk`). The current `texlive` cannot handle it and ends up in an infinite recursion. The code should be made more robust to deal with this cases (and we might as well make it more efficient).

### Additional context
Why the circular dependency exists: https://tug.org/pipermail/tex-live/2022-January/047648.html

### Notify maintainers

@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167226
