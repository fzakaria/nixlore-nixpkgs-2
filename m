From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Tue, 08 Aug 2023 09:25:56 +0000
Message-ID: <246382.c1669250453@nixpkgs.nixlore.dev>
In-Reply-To: <246382@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#issuecomment-1669250453
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the newline, but I like using the `with` here - AFAIK Nix is lazily computed, so this shouldn't be a performance impact. Writing out 'pkgs.python.x' is unnecessary visual clutter imho; any more than two entries and it's officially saving typing. Ultimately I've written more here in its defence than I would have done just writing the things out, but I think it should be used more.
