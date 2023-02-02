From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux segfault when trying to share screen on Wayland
Date: Thu, 02 Feb 2023 03:38:07 +0000
Message-ID: <213058.c1413107811@nixpkgs.nixlore.dev>
In-Reply-To: <213058@nixpkgs.nixlore.dev>
References: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058#issuecomment-1413107811
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it couldn't find libpulse.so even though #205790 was merged. Are you sure you're using a version built after that PR was merged?

I guess... I'm on nixpkgs-unstable and I update pretty frequently. I can check that if Ill find a moment.

> Also I will be updating the package to 1.0.49 which may help as well, but it'll have to wait on #214062 because of fun Yarn stuff

No rush for me as the Flatpak version does the thing. Maybe it'll be fixed with a new build
