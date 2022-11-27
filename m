From: "Huy-Ngo" <Huy-Ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Sun, 27 Nov 2022 08:06:11 +0000
Message-ID: <202698.c1328192308@nixpkgs.nixlore.dev>
In-Reply-To: <202698@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#issuecomment-1328192308
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the views folder: currently, I put it at $out/share/honk, but by default honk would check the current folder instead. Should I patch that to read from `/run/current-system/sw/share/honk` (likely not a good idea because the installation is probably not system-wide) or patch the man page to tell them where to find it?
