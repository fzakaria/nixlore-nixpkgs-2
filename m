From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.qiskit-aer: 0.10.2 -> 0.10.3
Date: Sun, 13 Feb 2022 17:48:11 +0000
Message-ID: <159800.r881025264@nixpkgs.nixlore.dev>
In-Reply-To: <159800@nixpkgs.nixlore.dev>
References: <159800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159800#pullrequestreview-881025264
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression
```
https://github.com/NixOS/nixpkgs/pull/159800

1 package failed to build:
python39Packages.qiskit

12 packages built:
python310Packages.qiskit-aer python310Packages.qiskit-finance python310Packages.qiskit-ibmq-provider python310Packages.qiskit-ignis python310Packages.qiskit-nature python310Packages.qiskit-optimization python39Packages.qiskit-aer python39Packages.qiskit-finance python39Packages.qiskit-ibmq-provider python39Packages.qiskit-ignis python39Packages.qiskit-nature python39Packages.qiskit-optimization
```
```
       > ERROR: Could not find a version that satisfies the requirement qiskit-aer==0.10.2 (from qiskit) (from versions: none)
       > ERROR: No matching distribution found for qiskit-aer==0.10.2
       For full logs, run 'nix log /nix/store/34as8rdc7j64ryc4d5c9c0zz0afifxza-python3.9-qiskit-0.34.1.drv'.
