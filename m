From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Thu, 13 Jul 2023 14:21:54 +0000
Message-ID: <240543.c1634336173@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1634336173
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I swear I'm not dead! I started the improvements on my side.

Basically, vcpkg didn't allow at the time to set the path of the downloads and the path of the install tree separately. Now we'll be able to not do this fiddling with the symbolic links, and have one directory with installed packages in the home directory.

It will enable to do `vcpkg install fmt` without manifest mode, which didn't work with my initial work. I'll try to push as fast as I can, and it the worst case I'll push it as a package improvement.
