From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `actions` and `filters` options to Fail2ban module
Date: Mon, 03 Jul 2023 18:06:21 +0000
Message-ID: <241321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241321
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of today, the Fail2ban NixOS module exposes options to generate the config files and to create and setup new jails, but lacks a way to define new actions and filters, rendering the manual creation of files in `/etc/fail2ban/action.d` and `/etc/fail2ban/filter.d` via `envirnoment.etc` the only [way to do this operation](https://nixos.wiki/wiki/Fail2ban#Extending_Fail2ban).

## Feature request

Since the Fail2ban already has a `jails` option that deals with creating new jails, it would be awesome to see an `actions` and `filters` ones to do essentially the same thing but with this other kind of objects.

## Notify maintainers

@edolstra @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241321
