From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kile-wl:_2021-09-30_=E2=86=92_2023-07-23?=
Date: Fri, 25 Aug 2023 10:35:06 +0000
Message-ID: <251079.rc1305494839@nixpkgs.nixlore.dev>
In-Reply-To: <251079.patch.89091b56f791@nixpkgs.nixlore.dev>
References: <251079@nixpkgs.nixlore.dev> <251079.patch.89091b56f791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251079#discussion_r1305494839
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -1,28 +1,26 @@
> -{ lib, fetchFromGitLab, unstableGitUpdater, rustPlatform, scdoc }:
> +{ lib, fetchFromGitLab, unstableGitUpdater, rustPlatform }:

```suggestion
{
  lib,
  fetchFromGitLab,
  unstableGitUpdater,
  rustPlatform,
}:
```
