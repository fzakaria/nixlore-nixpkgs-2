From: "usul0184" <usul0184@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Mon, 29 Apr 2024 06:41:36 +0000
Message-ID: <164021.c2081988112@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2081988112
X-GitHub-Login: usul0184
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing something wrong, but I still don't see `heif.thumbnailer` in `/run/current-system/sw/share/thumbnailers` even after adding `environment.pathsToLink = [ "share/thumbnailers" ];`?  For what it's worth, I do see `evince.thumbnailer`, `gnome-font-viewer.thumbnailer`, and `totem.thumbnailer`.
