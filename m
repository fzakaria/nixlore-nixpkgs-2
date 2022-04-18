From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty crashes on start
Date: Mon, 18 Apr 2022 00:06:41 +0000
Message-ID: <136123.c1100973288@nixpkgs.nixlore.dev>
In-Reply-To: <136123@nixpkgs.nixlore.dev>
References: <136123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136123#issuecomment-1100973288
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me running with `env WAYLAND_DISPLAY= alacritty` allows it to run avoiding the OpenGL error on Intel integrated graphics. I'm not sure what the correct fix to avoid this is though. `WAYLAND_DISPLAY` is `wayland-1` for me by default after starting SwayWM, which must be wrong.
