From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Mon, 30 Aug 2021 08:34:43 +0000
Message-ID: <136107.c908154309@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-908154309
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to interfer the least with the non static derivations using stdenv.hostPlatform.isStatic conditional extensively or only adding an override in pkgs/top-level/static.nix

pkgs/top-level/static.nix has been removed in staging, so you should modify the main derivations
