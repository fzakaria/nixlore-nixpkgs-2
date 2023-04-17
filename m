From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Mon, 17 Apr 2023 04:53:48 +0000
Message-ID: <201027.c1510695074@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510695074
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the package override system to make package metadata available. This allows overrides to take things like the package version, source (e.g. `root`, `hosted`, `path`, `git`) and dependency type (e.g. `root`, `direct`, `transitive`) into consideration.

The version is especially useful - if a package adds a dependency in a new version, old versions don't need to include it.
