From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop from nixos-unstable can't open links
Date: Sat, 15 May 2021 14:16:49 +0000
Message-ID: <120228.c841665706@nixpkgs.nixlore.dev>
In-Reply-To: <120228@nixpkgs.nixlore.dev>
References: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-841665706
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Seems to be fixed. `nix run nixpkgs/nixos-unstable#element-desktop` just gave me a version in which I could open links again. So I  guess some update/dependency update fixed the issue.~~

Nvm, `nix run nixpkgs/nixos-unstable#element-desktop` still has the same issue. `nix run nixpkgs#element-desktop` also has the issue, so not fixed on master.
