From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rsbkb: init at 1.1
Date: Thu, 19 Jan 2023 00:46:01 +0000
Message-ID: <211487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211487
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds the [rsbkb](https://github.com/trou/rsbkb) et of command-line tools for encoding and decoding things. I.e. converting t/from hexadecimal, URL en/decoding, time code parsing, etc.. Those familiar with CyberChef can consider it a command-line version of its most common functions.

This package features BusyBox-style symlinks for its various functions.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211487
base-commit: 4f50411cfc6cb793479818dec6b88732474a4afe
