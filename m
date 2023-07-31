From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-*: 0.15.11 -> 1.0.0
Date: Mon, 31 Jul 2023 12:38:03 +0000
Message-ID: <246186.c1658293047@nixpkgs.nixlore.dev>
In-Reply-To: <246186@nixpkgs.nixlore.dev>
References: <246186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246186#issuecomment-1658293047
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tek you need to add it to the service's path (it can't access the system packages as a security measure).

See [my dotfiles](https://git.belanyi.fr/ambroisie/nix-config/src/branch/main/modules/services/woodpecker/agent-exec/default.nix) for an example.
