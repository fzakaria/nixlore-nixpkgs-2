From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] at-spi2-core: make introspection unconditional
Date: Thu, 13 Oct 2022 19:44:44 +0000
Message-ID: <195850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195850
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

We don't need to make it conditional anymore. With this the (cross) gtk3 build builds again. It was failing before because it missed the gir files from Atk.

As far as I know this is a no-op for 'native' builds, so can go to master without issues.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux (cross-compiled)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195850
base-commit: 7201af5b8ab701a77bdf0548f50f810f8759d861
