From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: pass hostEqualsTarget to builder
Date: Tue, 10 Jan 2023 20:37:09 +0000
Message-ID: <210097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently gcc's builder.sh (ab)uses `targetConfig` to determine if host==target.  For external bootstrap we may need to pass a `targetConfig` even for native builds.  Therefore this commit passes a separate flag to indicate if host==target.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210097
base-commit: d81bc4beae4fc72ef320285f2013262f76ac80dc
