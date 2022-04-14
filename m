From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CODEOWNERS: Add layus for autoPatchelfHook
Date: Thu, 14 Apr 2022 07:57:37 +0000
Message-ID: <168597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168597
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the re-implementation in Python [merged](https://github.com/NixOS/nixpkgs/pull/149731), it no longer makes sense for me to track issues and pull requests. I did this originally because people were forgetting (rightfully so) to run tests against all that proprietary stuff we have in nixpkgs that is using `autoPatchelfHook`.

We still can't test these automatically but with me no longer being the author of the code, I hereby drop my entry in `CODEOWNERS` and instead replace it with @layus, who's the author of the rewrite.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168597
base-commit: 1a70fa8acbb88bb2832134f5eabb6cc36ab4cef4
