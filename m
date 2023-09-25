From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The FDK AAC codec is under an incorrect license
Date: Mon, 25 Sep 2023 20:01:02 +0000
Message-ID: <257324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257324
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The FDK AAC codec is under the Apache License and not Non-free Redistributable as would be expected from its actual license text.

This is probably because the library that is being used to get the codec (opencore-amr) is under the Apache License but the _FDK library_ is very much not.

### Expected behavior
Have the FDK codec under Non-free Redistributable, or ideally a variant that allows a cached executable to be distributed.

### Additional context
https://github.com/NixOS/nixpkgs/blob/715d72e967ec1dd5ecc71290ee072bcaf5181ed6/pkgs/development/libraries/fdk-aac/default.nix#L23

### Notify maintainers

@codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257324
