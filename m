From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diesel-cli is out-of-date
Date: Sun, 28 Mar 2021 18:02:07 +0000
Message-ID: <117899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117899
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `diesel-cli`

current version: `1.4.0`
desired version: `1.4.6`

###### Notify maintainers

maintainers: @danieldk

###### Note for maintainers

Please tag this issue in your PR.

###### Additional notes

I've tried to update this package myself, but ran into a lot of trouble specifically because I also want to add support for Barrel migrations (see [here](https://github.com/rust-db/barrel/blob/master/guides/diesel-setup.md) for an overview) to the Diesel CLI. If, alongside this package being updated, support was added for this via `override`, it'd be much appreciated (since as far as I can tell the only thing required is specifying a feature, and then another feature per enabled database).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117899
