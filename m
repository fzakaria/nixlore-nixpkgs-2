From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: 1.3.0 -> 1.6.0
Date: Wed, 08 Jul 2020 11:46:15 +0000
Message-ID: <92696.c655468053@nixpkgs.nixlore.dev>
In-Reply-To: <92696@nixpkgs.nixlore.dev>
References: <92696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92696#issuecomment-655468053
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 3 common DNS plugins I might end up using - the others should be simple enough to be packaged once someone starts using them.

I was able to access these plugins from a `nix-shell` containing the additional python package, so I assume adding them to `PYTHONPATH` is all that's needed.

@FRidh, @domenkozar, do you have any opinions on a `certbotWithPackages`, `certbot-full` or similar?
