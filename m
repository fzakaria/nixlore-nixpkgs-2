From: "0nyr" <0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to open
Date: Fri, 09 Aug 2024 23:00:19 +0000
Message-ID: <221698.c2278854948@nixpkgs.nixlore.dev>
In-Reply-To: <221698@nixpkgs.nixlore.dev>
References: <221698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221698#issuecomment-2278854948
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long story short, don't try to install `steam` as a package, but use this instead: `programs.steam.enable = true;`
