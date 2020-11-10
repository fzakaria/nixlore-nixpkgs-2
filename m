From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Tue, 10 Nov 2020 22:49:38 +0000
Message-ID: <100007.c725014547@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#issuecomment-725014547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting qiskit failures

```
  ERROR: Could not find a version that satisfies the requirement qiskit-aqua==0.8.0 (from qiskit==0.23.0) (from versions: none)
  ERROR: No matching distribution found for qiskit-aqua==0.8.0 (from qiskit==0.23.0)
cannot build derivation '/nix/store/nxpm2b6z71kp0vakgv5xd6a2maw7v7xa-env.drv': 2 dependencies couldn't be built
[32 built (2 failed), 338 copied (1314.0 MiB), 221.7 MiB DL]
error: build of '/nix/store/nxpm2b6z71kp0vakgv5xd6a2maw7v7xa-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/100007
2 packages marked as broken and skipped:
python37Packages.qasm2image python38Packages.qasm2image

2 packages failed to build:
python37Packages.qiskit python38Packages.qiskit

30 packages built:
google-music-scripts home-assistant python27Packages.docplex python27Packages.pylatexenc python37Packages.docplex python37Packages.fastjsonschema python37Packages.google-music python37Packages.httpcore python37Packages.httpx python37Packages.pproxy python37Packages.pylatexenc python37Packages.qiskit-aer python37Packages.qiskit-aqua python37Packages.qiskit-ibmq-provider python37Packages.qiskit-ignis python37Packages.qiskit-terra python37Packages.retworkx python38Packages.docplex python38Packages.fastjsonschema python38Packages.google-music python38Packages.httpcore python38Packages.httpx python38Packages.pproxy python38Packages.pylatexenc python38Packages.qiskit-aer python38Packages.qiskit-aqua python38Packages.qiskit-ibmq-provider python38Packages.qiskit-ignis python38Packages.qiskit-terra python38Packages.retworkx
```
