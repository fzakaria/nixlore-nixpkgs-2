From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux segfault when trying to share screen on Wayland
Date: Wed, 01 Feb 2023 23:07:43 +0000
Message-ID: <213058.c1412874027@nixpkgs.nixlore.dev>
In-Reply-To: <213058@nixpkgs.nixlore.dev>
References: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058#issuecomment-1412874027
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it couldn't find libpulse.so even though #205790 was merged. Are you sure you're using a version built after that PR was merged?

Also I will be updating the package to 1.0.49 which may help as well, but it'll have to wait on #214062 because of fun Yarn stuff
