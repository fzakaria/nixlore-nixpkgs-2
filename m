From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Fri, 28 Apr 2023 12:59:00 +0000
Message-ID: <228730.c1527526950@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1527526950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires an icon theme containing icons like `pan-down-symbolic` and `open-menu-symbolic`, for example `gnome.adwaita-icon-theme`. Unfortunately, we cannot really specify such dependency in Nix.
