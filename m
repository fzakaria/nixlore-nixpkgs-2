From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems/platforms.nix: fix broken mips32 detection
Date: Wed, 24 Aug 2022 05:16:40 +0000
Message-ID: <170737.c1225203891@nixpkgs.nixlore.dev>
In-Reply-To: <170737@nixpkgs.nixlore.dev>
References: <170737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170737#issuecomment-1225203891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping... #183487 has merged so we have a bootstrap-files for mips32 ( = majority of OpenWRT hardware).  This PR and #185176 are the only things preventing `stdenv` from building.
