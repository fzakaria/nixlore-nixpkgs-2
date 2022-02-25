From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipopt package is missing its binary
Date: Fri, 25 Feb 2022 17:04:02 +0000
Message-ID: <161858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161858
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

The `ipopt` package doesn't include a `bin/` folder. I am looking for a version of `ipopt` which includes the executable. Are we building the package incorrectly such that it doesn't include a binary?

Any and all help/advice is much appreciated :bow:

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A ipopt`
2. inspect output - notice there is no `bin/` folder

### Expected behavior
A clear and concise description of what you expected to happen.

I want the `ipopt` executable.

### Notify maintainers

@abbradar
@markuskowa might know something about this? :man_shrugging:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161858
