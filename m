From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysbench crashes on x86-64 machines without AVX
Date: Wed, 14 Apr 2021 18:12:19 +0000
Message-ID: <119446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119446
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launching sysbench on a x86-64 machine without AVX results in a `SIGILL` crash due to a `vxorpd` instruction.

I've tried the versions in 20.09 and unstable, same result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119446
