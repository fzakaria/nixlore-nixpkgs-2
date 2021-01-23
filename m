From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog_1: add support for pkgsStatic
Date: Sat, 23 Jan 2021 16:11:03 +0000
Message-ID: <110586.c766111249@nixpkgs.nixlore.dev>
In-Reply-To: <110586@nixpkgs.nixlore.dev>
References: <110586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110586#issuecomment-766111249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110586` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- mtxclient
- nheko
- pdal
- waybar

  1 package failed to build and already failed to build on hydra master:

- bear: log https://termbin.com/6hdue <https://termbin.com/6hdue>

  8 packages failed to build and are new build failures:

- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aer: log was empty
- python37Packages.qiskit-aqua: log was empty
- python37Packages.qiskit-ignis: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aer: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.qiskit-ignis: log was empty

6 packages built:

- hal-hardware-analyzer
- python37Packages.tiledb
- python38Packages.tiledb
- spdlog (spdlog_1)
- spdlog_0
- tiledb
