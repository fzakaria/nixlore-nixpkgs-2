From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Wed, 02 Jun 2021 00:14:49 +0000
Message-ID: <121606.c852583484@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-852583484
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed all comments in latest force-push.
* All instances of ``rm -rf`` -> ``rm -r``
* Removed ``pybind11`` from ``propagatedBuildInputs``
* Removed all optional inputs from ``python3Packages.qiskit``
* Updated ``python3Packages.retworkx 0.8.0 -> 0.9.0``
