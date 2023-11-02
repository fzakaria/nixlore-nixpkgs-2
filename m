From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.gnu64.bash` fails to build on `x86_64-linux`
Date: Thu, 02 Nov 2023 10:25:19 +0000
Message-ID: <243164.c1790460121@nixpkgs.nixlore.dev>
In-Reply-To: <243164@nixpkgs.nixlore.dev>
References: <243164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243164#issuecomment-1790460121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the fix isn't really complete.  If you cross-compile between two platforms that have the same `.config` triple but aren't `==`-equal (for example you added a `-march=` or `-mtune=` compiler flag) you'll still hit this bug.
