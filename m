From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Fri, 29 Apr 2022 02:53:27 +0000
Message-ID: <169193.c1112830876@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1112830876
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matklad a solution might be as simple as improving this line https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L147
