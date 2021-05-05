From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity-gtk3: re-introduce at 3.0.2
Date: Wed, 05 May 2021 12:37:48 +0000
Message-ID: <121788.c832652863@nixpkgs.nixlore.dev>
In-Reply-To: <121788@nixpkgs.nixlore.dev>
References: <121788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121788#issuecomment-832652863
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121788` at 6a6f32ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- audacity (audacity-gtk2)
- audacity-gtk3

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/audacity/default.nix:110:3:
```
    |
110 |   buildInputs = [
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/audio/audacity/default.nix:74:5:
```
   |
74 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 121788` at 6a6f32ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- audacity (audacity-gtk2)
- audacity-gtk3
