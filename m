From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] check-meta.nix: use meta.availableOn
Date: Sun, 01 Jan 2023 23:57:27 +0000
Message-ID: <208686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208686
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This eliminates duplicated logic, and also enables the use of `lib.systems.inspect.patterns` patterns (from #37395) in `meta.badPlatforms`.

This PR includes the changes in #208687.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208686
base-commit: 1a99acd069d81883afb2be9bc975cf349b58e7be
