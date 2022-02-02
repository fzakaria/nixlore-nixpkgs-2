From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Wed, 02 Feb 2022 18:02:54 +0000
Message-ID: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both package have reached their end of life together with their respective firefox versions and should be removed before NixOS 22.05.

- <del>`spidermonkey_68`:</del> https://github.com/NixOS/nixpkgs/pull/153451
- ~~`spidermonkey_78`: EOL since 2021/11~~
  - ~~required in polkit, but updated to mozjs-91 in https://gitlab.freedesktop.org/polkit/polkit/-/commit/a6bedfd09b7bba753de7a107dc471da0db801858~~
- ~~`spidermonkey_91`: EOL since 2022/09~~: https://github.com/NixOS/nixpkgs/pull/437382
- ~~`spidermonkey_102`: EOL since 2023/09~~

https://endoflife.date/firefox

@lostnet @abbradar @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157874
