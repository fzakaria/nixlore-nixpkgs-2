From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 17:59:22 +0000
Message-ID: <244866.c1646639988@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646639988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> partially split the modules, with a shared base and forgejo maintainers moving common options from gitea to gitea-common

I think that is the best option to reduce code duplication and drift between the two but I wouldn't split the actual nix files but would add some helpers like isGitea/isForgejo and make things conditional based on that.
