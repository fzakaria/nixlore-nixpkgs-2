From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: setup hook should locate `cudart` from `buildInputs`
Date: Sun, 13 Aug 2023 17:47:40 +0000
Message-ID: <248952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248952
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In future we maybe should find a way to locate the cudart from buildInputs using setup hooks rather than using template rendering?.. The current set up pushes static outputs into build closure regardless of whether it's used. 

_Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1281601430_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248952
