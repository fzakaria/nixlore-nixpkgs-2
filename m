From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS has inconsistent types for environment variables
Date: Thu, 24 Jun 2021 14:24:18 +0000
Message-ID: <128018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128018
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Type for environment variables is inconsistent.

**To Reproduce**
Steps to reproduce the behavior:

In a NixOS config, set `systemd.services.foo.environment.MY_CONFIG = pkgs.hello;`. It works.

In a NixOS config, set `environment.variables.MY_CONFIG = pkgs.hello;`. It says `A definition for option 'environment.variables.MY_CONFIG' is not of type 'string or list of strings'`

**Expected behavior**

Environment variables can be moved between various options without surprises.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128018
