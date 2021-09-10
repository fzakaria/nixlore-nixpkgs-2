From: "mixedCase" <mixedCase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Fri, 10 Sep 2021 12:34:00 +0000
Message-ID: <137232.c916870643@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-916870643
X-GitHub-Login: mixedCase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this. Using Sway with Brave running on XWayland, amdgpu, kernel 5.10.62.

For whatever reason, I don't even get to see anything but a black screen when launching the browser by name or when restarting it from the button offered when changing a flag, but opening a link with `xdg-open http://google.com` allows me to start the browser in the same status as OP.
