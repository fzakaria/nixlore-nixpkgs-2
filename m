From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura Build Freezes on `test_sockets.py`
Date: Fri, 26 Jun 2020 05:14:18 +0000
Message-ID: <91544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91544
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing Cura with `nix-env` it freezes while, apparently, running tests.
Here is the command-line output of nix-env: https://gist.github.com/JonathanILevi/a87892e2d80ce4b14d18dbc3898f93e1

**To Reproduce**
Run `nix-env -iA unstable-pkgs.cura`.
(My OS is using `nixos-stable` channel, but I am installing Cura with `nixos-unstable`).

**Notify maintainers**
@gebner @OmnipotentEntity @nh2 @esclear @betaboon

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2351.f8248ab6d9e, spkgs-20.03.2351.f8248ab6d9e, upkgs-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91544
