From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-tools.buildImage contents attribute is assumed to be a string
Date: Mon, 27 Jun 2022 20:01:29 +0000
Message-ID: <179371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179371
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e67e1134f229296548949629d043af11ebe79ed3/pkgs/build-support/docker/default.nix#L423

When many of the examples show a list of packages :

- https://github.com/NixOS/nixpkgs/blob/8c972668313c6e61a39671efbe48bce148918aa5/pkgs/build-support/docker/examples.nix#L121
- https://github.com/NixOS/nixpkgs/blob/8c972668313c6e61a39671efbe48bce148918aa5/pkgs/build-support/docker/examples.nix#L158
- https://github.com/NixOS/nixpkgs/blob/8c972668313c6e61a39671efbe48bce148918aa5/pkgs/build-support/docker/examples.nix#L268

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179371
