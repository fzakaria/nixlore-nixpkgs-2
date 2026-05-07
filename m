From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Thu, 07 May 2026 17:56:51 +0000
Message-ID: <253154.c4399734817@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4399734817
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a single `pyproject = true` happy-path and a bunch of `*Hook` alternatives is more modular and reviewable IMO

At that point we could also drop the `pyproject` boolean and have a single `buildPyprojectPackage` helper and `mkDerivation`+hooks for other build systems.

What does `buildPythonPackage` buy us in the `pyproject = false` case?
