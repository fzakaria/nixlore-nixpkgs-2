From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Tue, 18 Aug 2020 02:32:08 +0000
Message-ID: <95713.c675213431@nixpkgs.nixlore.dev>
In-Reply-To: <95713@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#issuecomment-675213431
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Worked out last few bugs. 
* ``pythonPackages.retworkx`` now properly works as ``python37Packages.retworkx``, and is disabled for ``python27Packages``.
* muparserx is self-tested
* all review comments addressed.
* ``nix-review pr 95713`` runs locally
