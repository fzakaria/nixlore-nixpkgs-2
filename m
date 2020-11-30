From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cross-compile configuration for reMarkable 2 tablet
Date: Mon, 30 Nov 2020 08:58:29 +0000
Message-ID: <105432.c735650587@nixpkgs.nixlore.dev>
In-Reply-To: <105432@nixpkgs.nixlore.dev>
References: <105432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105432#issuecomment-735650587
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher Nice! I don't have an rM 2 to test but looks good to me.

>  This has been tested by installing Nix on the tablet and using nix-copy-closure to install cross-compiled packages.

What was your procedure for installing Nix on the tablet? Are you able to cross-compile Nix itself?

Edit: I was able to cross-compile and install Nix on the tablet but some of its dependencies (e.g. `bash`) were compiled for the wrong arch, so I am unsure if this is an issue with the cross build or Nix itself.
