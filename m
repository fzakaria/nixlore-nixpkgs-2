From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 18 Jun 2022 06:31:44 +0000
Message-ID: <176272.rc900705553@nixpkgs.nixlore.dev>
In-Reply-To: <176272.rc889598740@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.rc889598740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r900705553
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/configdir.patch b/pkgs/applications/office/bookletimposer/configdir.patch
> @@ -0,0 +1,33 @@
> [...]
> + import os.path
> + 
> +-if "DEBUG" in os.environ:
> +-    debug_enabled = True
> +-else:
> +-    debug_enabled = False
> +-
> ++debug_enabled = "DEBUG" in os.environ

Right, removed that part of the patch.
