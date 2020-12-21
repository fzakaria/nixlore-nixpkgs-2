From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Mon, 21 Dec 2020 23:59:07 +0000
Message-ID: <107302.c749261070@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#issuecomment-749261070
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split my changes into two commits as requested. 

Not sure if https://github.com/LnL7/nix-darwin/issues/112 is relevant here, since I'm adding `buildx` support on the client. Ultimately I want Docker client to be able to find `$HOME/.nix-profile/libexec/docker/cli-plugins/docker-buildx` when I type `docker buildx` the same way `man curl` is able to find `$HOME/.nix-profile/share/man/man1/curl.1.gz`. Any pointers describing how this sort of thing is implemented with Nix would be appreciated.
