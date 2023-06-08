From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 08 Jun 2023 12:39:39 +0000
Message-ID: <157070.c1582510702@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1582510702
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 30 patches pulled from unstable on top of 22.11

Yikes. We should backport patches! Feel free to use the backport label or ask maintainers to do it if you don't have permission.
I surely hope the majority of those were suitable for backporting.

> `patchNixpkgs`

For future readers, proof of concept code (https://github.com/NixOS/nix/pull/6530) exists to add patch support to flake inputs natively.
