From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libepoxy fails to build on x86_64-darwin
Date: Sun, 15 Jan 2023 09:27:26 +0000
Message-ID: <210861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/205582349

It's a regression of the last `staging-next` iteration: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1382859644

Hydra reproduced the issue multiple times and on "my" machine it wouldn't reproduce at all over multiple attempts. It might be due to emulation on aarch64, but I'm just guessing.

/cc maintainers: @cillianderoiste @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210861
