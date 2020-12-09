From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: use nixpkgs' fmt instead of bundled one
Date: Wed, 09 Dec 2020 22:01:57 +0000
Message-ID: <106480.r548647495@nixpkgs.nixlore.dev>
In-Reply-To: <106480@nixpkgs.nixlore.dev>
References: <106480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106480#pullrequestreview-548647495
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Commits LGTM
* [x] Diff LGTM
* [ ] DOESN'T build via ``nix-review``:

```
https://github.com/NixOS/nixpkgs/pull/106480
13 packages failed to build:
hal-hardware-analyzer lizardfs nheko python37Packages.qasm2image python37Packages.qiskit python37Packages.qiskit-aer python37Packages.qiskit-aqua python37Packages.qiskit-ignis python38Packages.qasm2image python38Packages.qiskit python38Packages.qiskit-aer python38Packages.qiskit-aqua python38Packages.qiskit-ignis

11 packages built:
bear cloudcompare gerbera mtxclient pdal python37Packages.tiledb python38Packages.tiledb spdlog spdlog_0 tiledb waybar
```

I think I'd tried to essentially do this same thing before, but I don't remember what happened to that PR/why it didn't make it to ``master``. Probably some of these build failures.

I'm the maintainer for the ``pythonPackages.qiskit*``, so I can work to get a patch to get those working again.
