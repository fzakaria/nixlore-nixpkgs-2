From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.attrs: 21.4.0 -> 22.1.0
Date: Thu, 04 Aug 2022 10:36:55 +0000
Message-ID: <183375.c1205076262@nixpkgs.nixlore.dev>
In-Reply-To: <183375@nixpkgs.nixlore.dev>
References: <183375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183375#issuecomment-1205076262
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin evaluation depends on Python 2 because it's a [buildInput for GIMP on all platforms](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/graphics/gimp/default.nix#L53). Maybe GIMP is only a requirement for the Darwin channel?
