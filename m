From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.2102.0 -> 8.2108.0
Date: Tue, 14 Sep 2021 07:41:34 +0000
Message-ID: <137763.c918895360@nixpkgs.nixlore.dev>
In-Reply-To: <137763@nixpkgs.nixlore.dev>
References: <137763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137763#issuecomment-918895360
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137763` at 21f1fcdf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rsyslog
- rsyslog-light

--------

Result of `nixpkgs-review pr 137763` at 21f1fcdf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rsyslog
- rsyslog-light

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/rsyslog/default.nix:111:3:
```
    |
111 |   meta = {
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/rsyslog/default.nix:115:5:
```
    |
115 |     license = licenses.gpl3;
    |     ^
```
