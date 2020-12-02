From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace ssmtp with msmtp (which needs a corresponding module)
Date: Wed, 02 Dec 2020 15:58:28 +0000
Message-ID: <105710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105710
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ssmtp program is dead/unmaintained. The commonly suggested substitute is msmtp.

While [home-manager has a module for msmtp][1], NixOS lacks one.

[1]: https://github.com/nix-community/home-manager/blob/master/modules/programs/msmtp.nix

Let's:
- [x] ~~Add a NixOS module for msmtp.~~ __Done in #105831__

We should probably also:
- [x] Remove the ssmtp NixOS module and add migration instructions to the release notes (https://github.com/NixOS/nixpkgs/pull/167051)
- [x] Remove the ssmtp package (https://github.com/NixOS/nixpkgs/pull/167051)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105710
