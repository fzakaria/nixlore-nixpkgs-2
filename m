From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Mon, 29 Apr 2024 10:28:11 +0000
Message-ID: <164021.c2082375179@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2082375179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `libheif` has `bin` as the default output so you would need `environment.systemPackages = [ pkgs.libheif pkgs.libheif.out ];`

**Edit:** the thumbnailer file does not use an absolute path so you need both outputs.
