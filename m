From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux segfault when trying to share screen on Wayland
Date: Thu, 02 Feb 2023 10:58:59 +0000
Message-ID: <213058.c1413550827@nixpkgs.nixlore.dev>
In-Reply-To: <213058@nixpkgs.nixlore.dev>
References: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058#issuecomment-1413550827
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can now confirm that it was my fault and the problem was fixed in the meantime.
I tried to run the app using `nix-shell -p teams-for-linux` and I didn't have channels configured properly to get fresh packages (as I do my builds from Flake in my repo). In fact it was always getting older version from my local cache.

I close the issue, the app now works perfectly! Thanks for your assistance and sorry for wasting your time, I'm still new to Nix.
