From: "jsw08" <jsw08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monado: Using Monado and SteamVR
Date: Sat, 24 Feb 2024 09:30:17 +0000
Message-ID: <258196.c1962310259@nixpkgs.nixlore.dev>
In-Reply-To: <258196@nixpkgs.nixlore.dev>
References: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196#issuecomment-1962310259
X-GitHub-Login: jsw08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by overriding the steam to include monado, then it shows up at /usr/share/steamvr-monado (or a similar path) when using steam-run.
