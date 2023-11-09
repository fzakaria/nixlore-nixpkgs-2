From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Thu, 09 Nov 2023 22:12:25 +0000
Message-ID: <251465.c1804763707@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1804763707
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be all good now. Note that vcpkg needs CMake 3.27 and only 3.26 is packaged as far as I can see. This will cause vcpkg to download a pre-compiled cmake. It works on macos, it works on Linux when nix packages are used outside of nixos, but I doubt it will work on nixos. I see that #261427 has been merged, but testing staging seems to be taking a lot of time (I'm 9 hours in getting it built)
