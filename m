From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Wayland not launching with Mesa 23
Date: Mon, 27 Mar 2023 14:43:48 +0000
Message-ID: <223331.c1485247727@nixpkgs.nixlore.dev>
In-Reply-To: <223331@nixpkgs.nixlore.dev>
References: <223331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223331#issuecomment-1485247727
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be caused by `kwin_wayland` (and/or wayland or other libs) using `pkgs.mesa` (which is still defaulting to `mesa_22`) as dependency at compile time, but trying to use `mesa_23` at runtime?
