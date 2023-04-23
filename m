From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Sun, 23 Apr 2023 11:52:19 +0000
Message-ID: <224332.c1519047218@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1519047218
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know the drivers in `/run/opengl-driver/lib/dri/` are only used by `libva` for video acceleration. If those drivers can't be loaded it should fall back on software decoding without affecting the program itself and unless it is trying to play a video it shouldn't result in a black screen.

@SuperSandro2000 - you're listed as maintainer on `libva`, have you seen these errors before?
