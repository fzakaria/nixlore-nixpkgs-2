From: "julian1" <julian1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 6.0.11 -> 7.0.0
Date: Sun, 16 Apr 2023 04:54:50 +0000
Message-ID: <215985.c1510056033@nixpkgs.nixlore.dev>
In-Reply-To: <215985@nixpkgs.nixlore.dev>
References: <215985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215985#issuecomment-1510056033
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for maintaining Kicad!

I've got 6.0.11 running ok. But had to revert https://github.com/NixOS/nixpkgs/pull/216182/commits/4ec05165a3afb988fc82aadd017fd2539e96e1a4 also, since I couldn't get the Kicad patch https://github.com/NixOS/nixpkgs/pull/215985/commits/6fdb83a15f3014a17d68dcde9a70f2bf0ca5d2c5 to accept wxwidgets 3.2.2.1 to work for v6. 

The ability to run both versions side-by-side would be ideal for my own needs. 
If I fiddle with it some more, I'll try to extract kicad6 as a separate package.
