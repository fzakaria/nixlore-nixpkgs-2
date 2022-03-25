From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Release Schedule for 22.05
Date: Fri, 25 Mar 2022 21:45:58 +0000
Message-ID: <165792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165792
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a GitHub issue now to make it editable which is not the case on [Discourse](https://discourse.nixos.org/t/lets-have-a-great-22-05-release-cycle/18357).

|| Date | Branches Affected | Events |
|-| --- | --- | --- |
|:heavy_check_mark:| April, 03 | - | Ask ecosystems for desired changes, in "Feature Freeze" |
|:heavy_check_mark:| April, 17 | `staging-next`, `staging` | Restrict breaking changes to Release Critical Packages |
|:heavy_check_mark:| May, 01 | `staging-next`, `staging` | Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes |
|:heavy_check_mark:| May, 07 | `master` | (Day before ZHF) merge `staging-next` into `master`, prep for ZHF |
|:heavy_check_mark:| May, 08 | `master` | Begin ZHF, Focus on minimizing regressions in PRs targeting `master` |
|:heavy_check_mark:| May, 15 | `master` | Merge first `staging-next` fixes into `master`; begin second `staging-next` cycle |
|:heavy_check_mark:| May, 15 | `staging` | Unrestrict all breaking changes; new changes will not be present in `master` before branch-off |
|:heavy_check_mark:| May, 22 | `master` | Merge second `staging-next` fix cycle |
|:heavy_check_mark:| May, 22 | `staging-next` | Unrestrict all breaking changes; new changes will not be present in `master` before branch-off |
|:heavy_check_mark:| May, 22 | `master`, `22.05` | Perform Branch-off, create release channels, create new beta / unstable tags |
|:heavy_check_mark:| May, 22 | `master`, `22.05` | ZHF transitions to "backporting" workflow |
|:heavy_check_mark:| May, 22 | `22.05` | Prepare for release, finish remaining issues |
|:heavy_check_mark:| May, 30 | `22.05` | Release! Also, ZHF ends |
|:heavy_check_mark:| June, 30 | - | Release Retrospective Meeting |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165792
