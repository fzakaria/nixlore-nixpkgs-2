From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Wed, 18 Aug 2021 14:43:53 +0000
Message-ID: <134509.c901175206@nixpkgs.nixlore.dev>
In-Reply-To: <134509@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#issuecomment-901175206
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxeaubrey in [backgrounds/build.meson](https://gitlab.gnome.org/GNOME/gnome-backgrounds/-/blob/master/backgrounds/meson.build#L29) it installs the files in backgrounddir and metadatadir, which are derived from datadir, so datadir still has to point to $out.
