From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conmon: update git sha after upstream v2.1.2 retag
Date: Thu, 23 Jun 2022 19:06:35 +0000
Message-ID: <178786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178786
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Upstream retagged v2.1.2 onto a fixup that otherwise breaks with cri-o.
see: https://github.com/containers/conmon/commit/2bc95ee697e87d5f7b77063cf83fc32739addafe

This updates the sha in nixpkgs so we fetch the new "correct" v2.1.2

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178786
base-commit: a9bbbc8238e27384db4d5ac56aa786e4c8e40882
