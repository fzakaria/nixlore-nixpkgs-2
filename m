From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Tue, 01 Jun 2021 12:02:54 +0000
Message-ID: <123843.c852068430@nixpkgs.nixlore.dev>
In-Reply-To: <123843@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#issuecomment-852068430
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both ppsspp from 20.09 and this PR work for me when forcing XWayland with `env -u WAYLAND_DISPLAY`.
