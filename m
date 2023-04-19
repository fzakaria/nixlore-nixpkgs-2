From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Wed, 19 Apr 2023 01:43:21 +0000
Message-ID: <199379.c1514016618@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1514016618
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative, I got [xwaylandvideobridge](https://invent.kde.org/davidedmundson/xwaylandvideobridge) working. It allows you to stream audio if you run it before starting your screen share. Unsure if it works for X11, but did for me on Wayland. I packaged it [here](https://github.com/michaelBelsanti/nur-packages/blob/master/pkgs/xwaylandvideobridge/default.nix) in case anyone wants to try it. You need to use Discord Canary for it to work.
