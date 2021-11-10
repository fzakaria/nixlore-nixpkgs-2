From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland+Grid tiling+App menu in title bar+gtk app=App menu as a separate window
Date: Wed, 10 Nov 2021 09:53:36 +0000
Message-ID: <145274.c964964367@nixpkgs.nixlore.dev>
In-Reply-To: <145274@nixpkgs.nixlore.dev>
References: <145274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145274#issuecomment-964964367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a bug in grid tiling and/or app menu. On  wayland, menus are separate _popup_ surfaces from the window and the compositor should deal with them as such.

Possibly https://github.com/Bismuth-Forge/bismuth/issues/115
