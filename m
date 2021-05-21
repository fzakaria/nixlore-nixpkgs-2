From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Fri, 21 May 2021 19:17:33 +0000
Message-ID: <116275.c846190174@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-846190174
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could move the code to be under the gerbil directory, but so as not to cause chicken-and-egg issues, it has to be addressed from a name outside of the gerbil hierarchy, because the gerbil hierarchy depends on it. Thus, I could register, e.g. `POP` directly under `pkgs`, but that wouldn't make it nicer than being under `pkgs.lib`.
