From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/filesystems: utillinux -> util-linux
Date: Mon, 17 May 2021 13:39:22 +0000
Message-ID: <123360.c842332903@nixpkgs.nixlore.dev>
In-Reply-To: <123360@nixpkgs.nixlore.dev>
References: <123360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123360#issuecomment-842332903
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Some of them set `utillinux = pkgs.util-linux;`, but others don't.

The apparmor one probably doesn't get evaluated on any of my systems, hence why I didn't notice it.
