From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix generates invalid hash when yarn.lock has multiple algos for a package
Date: Fri, 03 Apr 2026 11:49:00 +0000
Message-ID: <198312.c4183152051@nixpkgs.nixlore.dev>
In-Reply-To: <198312@nixpkgs.nixlore.dev>
References: <198312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198312#issuecomment-4183152051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarn2nix` is being removed in:

- https://github.com/NixOS/nixpkgs/pull/493108
- https://github.com/NixOS/nixpkgs/issues/324246

Please report any issues with `yarn{Config,Build}Hook` and `fetchYarnDeps` in a new issue.
