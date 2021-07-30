From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linux/common-config.nix: disable LPAE on armv7l-linux
Date: Fri, 30 Jul 2021 19:56:52 +0000
Message-ID: <132162.c890121351@nixpkgs.nixlore.dev>
In-Reply-To: <132162@nixpkgs.nixlore.dev>
References: <132162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132162#issuecomment-890121351
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this fixes a bug introduced before 21.05 was forked, yes this fits the criteria for backporting.

As armv7 is not a higher tier platform, it's unlikely we had users *relying on LPAE* since the recent change. *Especially* considering native armv7 builds were not working correctly for a while.
