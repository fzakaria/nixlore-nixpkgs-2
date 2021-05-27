From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Thu, 27 May 2021 12:31:20 +0000
Message-ID: <121606.c849592645@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-849592645
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Result of `nixpkgs-review pr 121606` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 4 packages failed to build:
> 12 packages built:

@dotlambda Due to your request to move ``pybind11`` to ``nativeBuildInputs``. Will revert that.
```
ERROR: Could not find a version that satisfies the requirement pybind11>=2.6 (from qiskit-aer)
ERROR: No matching distribution found for pybind11>=2.6
```
