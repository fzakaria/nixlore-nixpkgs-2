From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: Does not render `.rst` files
Date: Tue, 07 Sep 2021 19:48:03 +0000
Message-ID: <137021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137021
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The gitlab services does not render `.rst` files by defaullt

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.gitlab.enable = true;`
2. Look at a `.rst` file in a repository
3. Notice that the output is plain text

### Expected behavior
I expect the files to be rendered with docutils.

### Notify maintainers

@fpletz @globin @krav @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137021
