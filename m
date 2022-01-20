From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 10:01:12 +0000
Message-ID: <155709.c1017305733@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017305733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A common misunderstanding

I this documented somewhere? Is `system` in `defaultPackage.${system}` the runtime aka "host" system?

> It's just that there is no standard flake output attribute for cross-compiled packages yet,

Why would these be attributes? Presumably a cross-compiled package can be compiled on any system that supports the build tools, so it suffers from the same "system" problem, except along a different axis.
