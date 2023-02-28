From: "berksmbl" <berksmbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP extensions not working on CLI
Date: Tue, 28 Feb 2023 12:12:29 +0000
Message-ID: <218797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218797
X-GitHub-Login: berksmbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Although I have PHP Extensions installed, I cannot access these extensions via the PHP CLI.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-shell -p php82`
2. `$ nix-shell -p php82Extensions.mongodb`
3. `$ php -m`

### Expected behavior
Accessing the module on PHP CLI side after installing PHP Extension.
This causes commands executed by the CLI to result in errors in some PHP applications such as Laravel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218797
