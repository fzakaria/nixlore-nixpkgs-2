From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torch: add cudaCapabilities to passthru
Date: Thu, 09 Mar 2023 19:24:22 +0000
Message-ID: <220377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220377
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              From a brief look at the updated cuda section in the manual, it would be logical to take `cudaCapabilities` as an argument, rather than the compiled string. And to expose that in `python3Packages.torch` via `passthru`

...which gets even further beyond the scope, so let's skip it

_Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1118126938_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220377
