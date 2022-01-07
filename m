From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita 1.0.1, pangomm 2.50.0
Date: Fri, 07 Jan 2022 20:11:40 +0000
Message-ID: <153235.c1007706085@nixpkgs.nixlore.dev>
In-Reply-To: <153235@nixpkgs.nixlore.dev>
References: <153235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153235#issuecomment-1007706085
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the file `pkgs/development/libraries/pangomm/2.48.nix` be `pkgs/development/libraries/pangomm/2.50.nix` ?

No. The package name refers to ABI version: https://gitlab.gnome.org/GNOME/pangomm/-/blob/cd00ba55a53b71a41fb566827db8b7d7c28c36b6/meson.build#L13
