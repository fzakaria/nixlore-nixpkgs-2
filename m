From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=F0=9F=A6=9D_NixOS_22.11_-_Release_schedule?=
Date: Thu, 29 Sep 2022 21:34:00 +0000
Message-ID: <193585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193585
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are [Janne Heß](https://github.com/dasJ) & [Martin Weinelt](https://github.com/mweinelt), the release managers for NixOS 22.11 🦝 ("*Raccoon*").

Below you can find the release calendar for the next two months running up to the planned release at the end of November 2022. If something feels unclear to you, don't hesitate to reach out, we are here to guide the process and make sure this will be a satisfying release for all of us.

Stay tuned for updates!

## Schedule

<table>
    <tr>
        <td></td>
        <td>Date</td>
        <td>Affects</td>
        <td>Events</td>
    </tr>
    <tr>
        <td>✔️</td>
        <td>2022-10-03</td>
        <td>—</td>
        <td>Start discussion <https://github.com/NixOS/nixpkgs/issues/194208> about "Feature Freeze & Release Blockers" with ecosystem maintainers</td>
    </tr>
    <tr>
        <td>✔️</td>
        <td>2022-10-17</td>
        <td>all branches</td>
        <td>Restrict breaking changes to Release Critical Packages <https://nixos.github.io/release-wiki/Release-Critical-Packages.html></td>
    </tr>
    <tr>
        <td>✔️</td>
        <td>2022-10-31</td>
        <td>`staging`, `staging-next`</td>
        <td>Restrict all breaking changes with the exception of desktop environments</td>
    </tr>
    <tr>
        <td rowspan="2">✔️</td>
        <td rowspan="2">2022-11-07</td>
        <td>`master`</td>
        <td>Wait for `staging-next` merge into `master`; begin first `staging-next` cycle</td>
    </tr>
    <tr>
        <td>`master`</td>
        <td>Begin Zero Hydra Failures <https://github.com/NixOS/nixpkgs/issues/199919> campaign</td>
    </tr>
    <tr>
        <td rowspan="2">✔️</td>
        <td rowspan="2">2022-11-14</td>
        <td>`master`</td>
        <td>Wait for first `staging-next` merge into `master`; begin second `staging-next` cycle</td>
    </tr>
    <tr>
        <td>`staging`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td rowspan="8">✔️</td>
        <td rowspan="8">2022-11-21</td>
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
        <td>`master`, `release-22.11`</td>
        <td>Branch-off</td>
    </tr>
    <tr>
        <td>`master`, `release-22.11`</td>
        <td>Tag `22.11-beta` on `release-22.11`
 and `23.05-unstable` on `master`</td>
    </tr>
    <tr>
        <td>`master`, `release-22.11`</td>
        <td>Create release channels</td>
    </tr>
    <tr>
        <td>`master`, `release-22.11`</td>
        <td>ZHF fixes go into `master` and need to be backported to `release-22.11`</td>
    </tr>
    <tr>
        <td>`release-22.11`</td>
        <td>Prepare for release, finish remaining issues</td>
    </tr>
    <tr>
        <td>✔️</td>
        <td>2022-11-30</td>
        <td>`release-22.11`</td>
        <td>Release! Also, ZHF ends</td>
    </tr>
    <tr>
        <td></td>
        <td>2022-12-09.</td>
        <td>—</td>
        <td>Release Retrospective, everyone is invited to give feedback!</td>
    </tr>
</table

---

## Definitions

- Backport
    - Cherry-picking a change from `master` into `release-22.11`
    - Use the backport action by applying the `backport: release-22.11` tag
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
GitHub: https://github.com/NixOS/nixpkgs/issues/193585
