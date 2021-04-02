From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Fri, 02 Apr 2021 22:43:48 +0000
Message-ID: <118000.c812743829@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-812743829
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there were a number of tests disabled in 1.5 (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/julia/1.5.nix#L47-L56). I was able to remove all those hacks in 1.6, so now it just runs the default, unmodified test suite AFAICT.
