From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ecos: fix test_interface_bb.py tests
Date: Mon, 03 Oct 2022 16:26:55 +0000
Message-ID: <194244.c1265716673@nixpkgs.nixlore.dev>
In-Reply-To: <194244@nixpkgs.nixlore.dev>
References: <194244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194244#issuecomment-1265716673
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194244` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- python310Packages.cvxpy
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.scikit-survival
- python39Packages.cvxpy
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.scikit-survival

  2 packages built:

- python310Packages.ecos
- python39Packages.ecos

---

All failed build are also failing on master.
