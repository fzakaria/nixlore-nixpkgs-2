From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity needs to be updated to >= 0.8.19
Date: Tue, 29 Jun 2021 18:22:59 +0000
Message-ID: <128650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/128634, `python3` is updated to version 3.9 which is not supported by `pythonPackages.boto`. According to http://duplicity.nongnu.org/vers8/CHANGELOG.md, duplicity version 0.8.19 moved from boto to boto3.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: duplicity

current version: 0.8.17
desired version: 0.8.20

###### Notify maintainers

maintainers: @peti @gebner @StephenWithPH @enolan

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128650
