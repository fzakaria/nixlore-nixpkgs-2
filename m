From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] SDL2_mixer: 2.0.4 -> 2.6.3
Date: Mon, 27 Feb 2023 17:02:34 +0000
Message-ID: <218646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218646
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2_mixer: 2.0.4 -> 2.6.3

Release: https://github.com/libsdl-org/SDL_mixer/releases/tag/release-2.6.3

* Refactor: Re-ordered `configureFlags` to respect phases order.

Downstream breakage:
* lzwolf: pinning SDL2_mixer to 2.0.4 until next upgrade.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218646
base-commit: 68196a61c26748d3e53a6803de3d2f8c69f27831
