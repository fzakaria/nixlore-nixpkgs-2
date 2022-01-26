From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 17:23:52 +0000
Message-ID: <156830.c1022420749@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022420749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the GNOME portal should unset the environment variable:

https://gitlab.gnome.org/GNOME/xdg-desktop-portal-gnome/-/blob/081bff6ac8ca7a3f654e1da175be8a511a5359d7/src/xdg-desktop-portal-gnome.c#L206

And so should the plain one:

https://github.com/flatpak/xdg-desktop-portal/blob/75d16f5bf0be547cc3d7bfe55296cda6affc98d6/src/xdg-desktop-portal.c#L366
