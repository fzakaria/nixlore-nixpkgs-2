From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=F0=9F=A6=A6_NixOS_23.05_=E2=80=94_Release_Schedule?=
Date: Tue, 28 Mar 2023 11:59:56 +0000
Message-ID: <223562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223562
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are [Ryan Lahfa](https://github.com/RaitoBezarius) & [Martin Weinelt](https://github.com/mweinelt), the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 23.05 🦦 ("_Stoat_").

I also have the joy to work with [Lennart](https://lnrt.de/) [Mühlenmeier](https://github.com/riotbib/) and [Winter](https://github.com/winterqt) who will be [release editors](https://nixos.github.io/release-wiki/Release-Editors.html) for this NixOS 🦦 release.

Below you can find the release calendar for the next two months running up to the planned release at the end of May 2023. If something feels unclear to you, don't hesitate to reach out, we are here to guide the process and make sure this will be a satisfying release for all of us.

Stay tuned for updates!

<table>
    <tr>
        <td></td>
        <td>Date</td>
        <td>Affects</td>
        <td>Events</td>
    </tr>
    <tr>
        <td>:heavy_check_mark:</td>
        <td>2023-04-03</td>
        <td>—</td>
        <td>Start discussion <https://github.com/NixOS/nixpkgs/issues/224457> about "Feature Freeze & Release Blockers" with ecosystem maintainers</td>
    </tr>
    <tr>
        <td>:heavy_check_mark:</td>
        <td>2023-04-17</td>
        <td>all branches</td>
        <td>Restrict breaking changes to Release Critical Packages <https://nixos.github.io/release-wiki/Release-Critical-Packages.html></td>
    </tr>
    <tr>
        <td>:heavy_check_mark:</td>
        <td>2023-05-01</td>
        <td>all branches</td>
        <td>Restrict all breaking changes with the exception of desktop environments</td>
    </tr>
    <tr>
        <td rowspan="2">:heavy_check_mark:</td>
        <td rowspan="2">2023-05-08</td>
        <td>`master`</td>
        <td>Wait for `staging-next` merge into `master`; begin first `staging-next` cycle</td>
    </tr>
    <tr>
        <td>`master`</td>
        <td>Begin Zero Hydra Failures campaign</td>
    </tr>
    <tr>
        <td rowspan="2">:heavy_check_mark:</td>
        <td rowspan="2">2023-05-15</td>
        <td>`master`</td>
        <td>Wait for first `staging-next` merge into `master`; begin second `staging-next` cycle</td>
    </tr>
    <tr>
        <td>`staging`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td rowspan="8">:heavy_check_mark:</td>
        <td rowspan="8">2023-05-22</td>
        <td>`master`</td>
        <td>Wait for second `staging-next` merge into `master`</td>
    </tr>
    <tr>
        <td>`staging-next`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td>`master`</td>
        <td>Mark failing packages as broken</td>
    </tr>
    <tr>
        <td>`master`, `release-23.05`</td>
        <td>Branch-off</td>
    </tr>
    <tr>
        <td>`master`, `release-23.05`</td>
        <td>Tag `23.05-beta` on `release-23.05`
 and `23.05-unstable` on `master`</td>
    </tr>
    <tr>
        <td>`master`, `release-23.05`</td>
        <td>Create release channels</td>
    </tr>
    <tr>
        <td>`master`, `release-23.05`</td>
        <td>ZHF fixes go into `master` and need to be backported to `release-23.05`</td>
    </tr>
    <tr>
        <td>`release-23.05`</td>
        <td>Prepare for release, finish remaining issues</td>
    </tr>
    <tr>
        <td>:heavy_check_mark:</td>
        <td>2023-05-31</td>
        <td>`release-23.05`</td>
        <td>Release! Also, ZHF ends</td>
    </tr>
    <tr>
        <td></td>
        <td>2022-06-10</td>
        <td>—</td>
        <td>Release Retrospective, everyone is invited to give feedback!</td>
    </tr>
</table>

---

## Definitions

- Backport
    - Cherry-picking a change from `master` into `release-23.05`
    - Use the backport action by applying the `backport: release-23.05` tag
- Breaking change
    - A change that is likely to break downstream consumers
- Ecosystem maintainers
    - Maintainer teams that have enabled `enableFeatureFreezePing`  in [`maintainers/team-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix)
- [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
    - List of packages that usually cause widespread breakages
- Restriction
    - Changes of the mentioned kind cannot be merged while the restriction is active
- ZHF
    - Zero Hydra Failures
    - Period in which contributors focus on stabilizing packages
    - Usually through PRs targeted at the `master` branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223562
