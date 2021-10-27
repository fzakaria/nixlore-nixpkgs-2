From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 21.05: gitlab-runner is out of date with gitlab version
Date: Wed, 27 Oct 2021 14:37:03 +0000
Message-ID: <143170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143170
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

Master branch is on a newer version which is fine. The real issue is that the gitlab-runner version should be kept in sync with the released gitlab version to take advantage of the new features in each gitlab release. This is not done on 21.05.

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: gitlab-runner

current version: 13.12.0
desired version: 14.3.3

###### Notify maintainers

maintainers: @bachp @zimbatm @globin

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143170
