From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: document why we always propagate python
Date: Mon, 27 Jun 2022 19:03:21 +0000
Message-ID: <179318.c1167763989@nixpkgs.nixlore.dev>
In-Reply-To: <179318@nixpkgs.nixlore.dev>
References: <179318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179318#issuecomment-1167763989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that few extra rebuilds is such a big issue here. What's probably is a real issue is that those rebuilds might require the applications to stop providing the python modules and vice versa. Otherwise we may get double references if both the pythonPackage and its tooling are pulled in by a derivation.

Simply wrapping applications with another derivation would mean a tiny additional derivation instead of a larger rebuild.
