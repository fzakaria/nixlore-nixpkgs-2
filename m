From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: 0.10.3 -> 0.11.0
Date: Fri, 26 Mar 2021 18:11:06 +0000
Message-ID: <117712.c808421031@nixpkgs.nixlore.dev>
In-Reply-To: <117712@nixpkgs.nixlore.dev>
References: <117712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117712#issuecomment-808421031
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117712` at 4efc03fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elan

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/science/logic/elan/default.nix:29:5:
```
   |
29 |     (runCommand "0001-dynamically-patchelf-binaries.patch" {
   |     ^
```
