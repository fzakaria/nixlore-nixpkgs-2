From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.qiskit-{aer,aqua} tests take way too long
Date: Wed, 04 Nov 2020 07:23:44 +0000
Message-ID: <102724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit tests for python packages should be ~5 mins or less on a reasonable desktop. I think they've been going for >=1hr between `qiskit-aer` and `qiskit-aqua` on my review server.

Unit tests are highly encouraged to ensure packages are still coherent as we are often "more flexible" about version bounds than most upstream packages. We don't need to be as thorough as upstream is about regressions, we just need to ensure compatibility.

cc @drewrisinger

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102724
