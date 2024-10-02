From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam client Asian fonts issue
Date: Wed, 02 Oct 2024 04:54:10 +0000
Message-ID: <178121.c2387622747@nixpkgs.nixlore.dev>
In-Reply-To: <178121@nixpkgs.nixlore.dev>
References: <178121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178121#issuecomment-2387622747
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already fixed this issue in https://github.com/NixOS/nixpkgs/pull/312268, now steam will use the system fonts, and the font config in your home dir.

You can also use `programs.steam.fontPackages` if you won't want to introduce japanese fonts into your system.
