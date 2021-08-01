From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: 0.4.6 -> 0.5.0
Date: Sun, 01 Aug 2021 13:44:15 +0000
Message-ID: <132311.c890523529@nixpkgs.nixlore.dev>
In-Reply-To: <132311@nixpkgs.nixlore.dev>
References: <132311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132311#issuecomment-890523529
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132311` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bambootracker

---

Result of `nixpkgs-review pr 132311` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bambootracker

---

Result of `nixpkgs-review pr 132311` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bambootracker

Both directly launching the binary in `bin` & `open -a`ing the app bundle in `Applications` work fine.

---

Bump shouldn't be backported because the update introduced backwards-incompatible changes to the sound emulation.
