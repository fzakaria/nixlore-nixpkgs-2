From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Tue, 03 Oct 2023 20:48:57 +0000
Message-ID: <107233.c1745703376@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1745703376
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@godelized I believe you are starting zoom in X11 mode by unsetting `XDG_SESSION_TYPE=wayland`.

It will let you share X11 windows that are being handled by  Xwayland but not native wayland ones.
