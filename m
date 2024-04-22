From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Mon, 22 Apr 2024 21:25:16 +0000
Message-ID: <141803.c2070978727@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2070978727
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if numba needs an update. I'm not offering a PR because I'm out of context.
Arrived here from a warning in nixos-rebuild. And I'm still wondering how this is being triggered [still investigating].

It should come from the toplevel `pkgs` scope now, so it should never need to default to pulling them out of cudaPackages. I can update the nix expression though.
