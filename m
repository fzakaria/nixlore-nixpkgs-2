From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.osqp: 0.6.2.post0 -> 0.6.2.post5
Date: Thu, 13 Jan 2022 01:04:25 +0000
Message-ID: <154646.r851153557@nixpkgs.nixlore.dev>
In-Reply-To: <154646@nixpkgs.nixlore.dev>
References: <154646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154646#pullrequestreview-851153557
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86_64-linux:

```
8 packages failed to build:
python310Packages.qiskit-aer python310Packages.qiskit-aqua python310Packages.qiskit-finance python310Packages.qiskit-ibmq-provider python310Packages.qiskit-ignis python310Packages.qiskit-optimization python39Packages.qiskit python39Packages.qiskit-ibmq-provider

11 packages built:
python310Packages.cvxpy python310Packages.osqp python310Packages.scikit-survival python39Packages.cvxpy python39Packages.osqp python39Packages.qiskit-aer python39Packages.qiskit-aqua python39Packages.qiskit-finance python39Packages.qiskit-ignis python39Packages.qiskit-optimization python39Packages.scikit-survival
```

The downstream packages that are broken are ones that I maintain, some are broken on ``master``, should be fixed as much as possible when #154811 and #154720 are merged.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
