From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: 2.1.16 -> 2.2.0
Date: Sat, 14 May 2022 11:24:36 +0000
Message-ID: <172951.c1126694583@nixpkgs.nixlore.dev>
In-Reply-To: <172951@nixpkgs.nixlore.dev>
References: <172951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172951#issuecomment-1126694583
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in https://github.com/NixOS/nixpkgs/pull/172948#issuecomment-1126694075 we shouldn't be disabling for python versions based on the classifiers, if we followed this trend across nixpkgs we would severely restrict the packages available for e.g. python 3.10 and, in this case, pushing users to use python versions that are no longer properly maintained in nixpkgs (and we don't provide pre-built binaries for).

If the tests don't pass with recent python versions we should do our best to patch out small quirks, only disabling the package if it's clear significant changes are needed.
