From: "augyg" <augyg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No clear route on how to set time properly
Date: Thu, 26 Jan 2023 17:24:26 +0000
Message-ID: <212809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212809
X-GitHub-Login: augyg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I'm on NixOS and when I search for how to set my timezone in NixOS, nothing comes up that gives a clear answer.

I knew I wanted to use time.timeZone = " my timezone "

But had no clear direction on what the string should be, in my case it's America/Toronto which I found out by getting help on discord.

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

The docs should mention that you can set the string to one of the timezones found here:

https://en.wikipedia.org/wiki/List_of_tz_database_time_zones

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212809
