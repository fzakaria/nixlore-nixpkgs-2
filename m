From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.2006.0 -> 8.2102.0
Date: Tue, 09 Mar 2021 18:11:12 +0000
Message-ID: <115553.c794252557@nixpkgs.nixlore.dev>
In-Reply-To: <115553@nixpkgs.nixlore.dev>
References: <115553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115553#issuecomment-794252557
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115553` at bf9cf100 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- rsyslog <https://gist.github.com/01dc74f1fdcd9b10277e00809ec8084d>
- rsyslog-light <https://gist.github.com/abd4d224c0e740706e2526c7e707f690>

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

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/rsyslog/default.nix:115:5:
```
    |
115 |     license = licenses.gpl3;
    |     ^
```
