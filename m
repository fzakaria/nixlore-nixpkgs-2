From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Fri, 03 Jun 2022 14:33:02 +0000
Message-ID: <169193.c1146026061@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1146026061
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this also works fine `nix-shell -p git --run "sudo nixos-rebuild switch"`.
