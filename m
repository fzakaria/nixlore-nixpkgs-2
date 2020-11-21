From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace insync-portable 1.x with insync-headless 3.x
Date: Sat, 21 Nov 2020 18:37:36 +0000
Message-ID: <104515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104515
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: 1.5.7.37371
desired version: 3.0.4.10602

###### Notify maintainers

maintainers: @benley @aristidb

###### Note for maintainers

Insync-headless 3.x was released recently to replace the ancient insync-portable. I've already tried to package it here:
https://github.com/VanCoding/nix-insync-portable/blob/master/default.nix

But sadly, even though it says it's started, the CLI does not detect it as started. I've documented that in the repository and also notified the Insync devs here: https://forums.insynchq.com/t/nixos-portable-insync/15499

If anyone of you guys know why it's not working that'd would be great. Otherwise we'll have to close this until we get from the insync devs or someone else figures out why it does not work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104515
