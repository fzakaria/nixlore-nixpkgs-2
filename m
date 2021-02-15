From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 325.0.0 -> 327.0.0
Date: Mon, 15 Feb 2021 11:48:11 +0000
Message-ID: <113192.c779169962@nixpkgs.nixlore.dev>
In-Reply-To: <113192@nixpkgs.nixlore.dev>
References: <113192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113192#issuecomment-779169962
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113192` at a13ab247 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- google-cloud-sdk <https://gist.github.com/0cfdac724c32c8ab8abdf966a1a08095> (google-cloud-sdk-gce)

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/google-cloud-sdk/default.nix:44:5:
```
   |
44 |     ./gcloud-path.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/google-cloud-sdk/default.nix:45:5:
```
   |
45 |     ./gsutil-disable-updates.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/google-cloud-sdk/default.nix:48:3:
```
   |
48 |   installPhase = ''
   |   ^
```
