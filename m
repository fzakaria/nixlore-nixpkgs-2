From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Tue, 01 Jun 2021 23:36:11 +0000
Message-ID: <123843.c852559693@nixpkgs.nixlore.dev>
In-Reply-To: <123843@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#issuecomment-852559693
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-DUSE_WAYLAND_WSI=ON` is needed for wayland to work but https://github.com/hrydgard/ppsspp/issues/13845
to run it with xwayland use the `SLD_VIDEODRIVER=x11` env var
