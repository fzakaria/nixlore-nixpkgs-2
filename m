From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flashbench: 2012-06-06 -> 2020-01-23
Date: Sun, 14 Feb 2021 05:11:54 +0000
Message-ID: <112897.c778726812@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897#issuecomment-778726812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may make intuitive sense to put the "unstable" in the version field but I think this is misleading since it doesn't match the package name and version that Nix sees.

That function is by design broken and needs a fix. The last hundred or so PRs I reviewed where done with the unstable in the version number because people tend to use pname all over the place.

See https://github.com/NixOS/nixpkgs/issues/68518 and https://repology.org/projects/?search=flashbench which follow no version number at all.
