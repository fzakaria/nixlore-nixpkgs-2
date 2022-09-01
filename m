From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 19:10:27 +0000
Message-ID: <189321.c1234677682@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#issuecomment-1234677682
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> n *-bin situations where we need to patch existing binaries/libraries we use RUNPATH patching, but

This change would likely make it obsolete if it already adds the OpenGL path. However, there might be non-NixOS use cases which still need RUNPATH to contain cuda.

> when building from source cudaPackages are handled as good ole fashioned buildInputs.

Yea, if the package needs cuda at build time, I don't think there's anyway around this. Although I'm curious how the interaction between different cudatoolkits willhave.
