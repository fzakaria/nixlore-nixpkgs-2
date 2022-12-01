From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad error message for bad `mkOption` call
Date: Thu, 01 Dec 2022 01:38:44 +0000
Message-ID: <203848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I mess up the `mkOption` call, not even the eval trace shows which option contains the mistake.


### Steps To Reproduce

Steps to reproduce the behavior:

See
https://hercules-ci.com/github/hercules-ci/flake.parts-website/jobs/154

I'm pretty sure I'm the one who messed up, but maybe next time it will be an error I don't recognize.

### Expected behavior

`mkOption` error's show-trace contains the path to the option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203848
