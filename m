From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymanopt: fixed tests
Date: Tue, 23 May 2023 13:36:22 +0000
Message-ID: <233607.c1559380179@nixpkgs.nixlore.dev>
In-Reply-To: <233607@nixpkgs.nixlore.dev>
References: <233607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233607#issuecomment-1559380179
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot support multiple package version within the package set, sorry. This is because `PYTHONPATH` only ever supports one version of a library and python packages create a transitively collected `PYTHONPATH`, which will only run into conflicts.
