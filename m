From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.caribou: add patch for CVE-2021-3567
Date: Mon, 02 Aug 2021 00:41:17 +0000
Message-ID: <132323.c890623998@nixpkgs.nixlore.dev>
In-Reply-To: <132323@nixpkgs.nixlore.dev>
References: <132323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132323#issuecomment-890623998
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, the source comes with the vala pre-compiled to c, meaning we don't normally need to use vala here. But patching the vala source triggers a rebuild, which means we then _do_ need to perform the vala stage for this package... which doesn't appear to be that straightforward.
