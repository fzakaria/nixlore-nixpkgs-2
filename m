From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb: 0.4.0 -> 0.5.0
Date: Sun, 18 Sep 2022 18:18:55 +0000
Message-ID: <189993.c1250360701@nixpkgs.nixlore.dev>
In-Reply-To: <189993@nixpkgs.nixlore.dev>
References: <189993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189993#issuecomment-1250360701
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.duckdb-engine

For some reason `python39Packages.duckdb-engine` is fine for me on macos 10.15 but this always fails on `duckdb_engine/tests/test_basic.py::test_simple_string` :confused:
