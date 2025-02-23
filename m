From: "Narsil" <Narsil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 23 Feb 2025 17:25:34 +0000
Message-ID: <232458.c2676998098@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2676998098
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to also upgrade the version, but the new version has a new issue where Plugins/libQuadDPlugin.so doesn't get patched with some libstc++.so (Cxx11) symbols.

https://github.com/NixOS/nixpkgs/pull/384560
