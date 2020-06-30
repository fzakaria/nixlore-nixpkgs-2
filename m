From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra farm: bad state of aarch64 builders - blocking nixos-20.03 channel
Date: Tue, 30 Jun 2020 09:08:28 +0000
Message-ID: <91816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91816
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, [I've been unable](https://hydra.nixos.org/build/123127187#tabs-buildsteps) to make the default kernel build, but on the community aarch64 machine it built just fine.

Unfortunately I have no idea what's wrong; the logs themselves don't seem to show any error, but it could be e.g. some form of resource exhaustion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91816
