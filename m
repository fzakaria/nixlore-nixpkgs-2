From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linphone: use ffmpeg instead of ffmpeg_3
Date: Mon, 17 May 2021 14:31:20 +0000
Message-ID: <123366.c842373937@nixpkgs.nixlore.dev>
In-Reply-To: <123366@nixpkgs.nixlore.dev>
References: <123366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123366#issuecomment-842373937
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123366` at 614ba2b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- liblinphone
- linphone

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/linphone/default.nix:68:5:
```
   |
68 |     ./remove-bc_compute_full_version-usage.patch
   |     ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/applications/networking/instant-messengers/linphone/default.nix:40:3:
```
   |
40 | , python
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/linphone/default.nix:165:3:
```
    |
165 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/networking/instant-messengers/linphone/default.nix:12:3:
```
   |
12 | , fetchurl
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/linphone/default.nix:67:5:
```
   |
67 |     ./do-not-build-linphone-sdk.patch
   |     ^
```
