From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud recommends PostgreSQL
Date: Tue, 10 Jan 2023 16:28:22 +0000
Message-ID: <210063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210063
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
Our manual [says](https://nixos.org/manual/nixos/stable/index.html#module-services-nextcloud-basic-usage)
> it's recommended to use [services.postgresql](https://nixos.org/manual/nixos/stable/options.html#opt-services.postgresql.enable)

but upstream [says](https://docs.nextcloud.com/server/latest/admin_manual/configuration_database/linux_database_configuration.html)

> The MySQL or MariaDB databases are the recommended database engines.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

Explain why our recommendation differs from upstream's or update ours to match theirs.

cc @Ma27 @RaitoBezarius @SuperSandro2000 @Enzime

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210063
