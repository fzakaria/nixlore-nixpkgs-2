From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add package option
Date: Sun, 05 Mar 2023 21:06:46 +0000
Message-ID: <219700.c1455206385@nixpkgs.nixlore.dev>
In-Reply-To: <219700@nixpkgs.nixlore.dev>
References: <219700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219700#issuecomment-1455206385
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The convention in Nixpkgs is, as I perceived it, to only add a package option if there are multiple packages available in Nixpkgs itself. That's not the case for kanidm.

In any other case, [overriding the package through overlays](https://nixos.wiki/wiki/Overlays) is a much better solution:
