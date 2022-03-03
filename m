From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Thu, 03 Mar 2022 06:45:38 +0000
Message-ID: <162317.c1057728424@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1057728424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I dropped aarch64-linux from `limitedSupportedSystems`, as it seems better than not getting any evaluation, but we're apparently near our RAM limits.  Locally the eval succeeded with 32G RAM:
```
$ hydra-eval-jobs nixos/release-combined.nix -I . --verbose
```
