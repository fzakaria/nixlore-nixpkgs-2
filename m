From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Mon, 12 Dec 2022 01:06:16 +0000
Message-ID: <203304.c1345727679@nixpkgs.nixlore.dev>
In-Reply-To: <203304@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#issuecomment-1345727679
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked the package as broken for non-x86_64-linux since it should work (and did in the past), but doesn't any more. The [manual](https://nixos.org/manual/nixpkgs/stable/#sec-allow-unsupported-system) describes

> If a program ought to work on a certain platform, but doesn’t, the platform should be included in `meta.platforms`, but marked as broken with e.g. `meta.broken = !hostPlatform.isWindows`. Of course, this begs the question of what "ought" means exactly. That is left to the package maintainer.

which, in my opinion, fits to this case.
