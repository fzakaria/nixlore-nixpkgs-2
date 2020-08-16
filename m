From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: remove platform.all from packages
Date: Sun, 16 Aug 2020 02:54:20 +0000
Message-ID: <95551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95551
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildRustPackage` already sets `meta.platforms`.

https://github.com/NixOS/nixpkgs/blob/4789d6feafd9ba0613b9f1fd4dcd6b1ed0572f4b/pkgs/build-support/rust/default.nix#L244-L247

cc @bhipple @Ma27 @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95551
base-commit: 4789d6feafd9ba0613b9f1fd4dcd6b1ed0572f4b
