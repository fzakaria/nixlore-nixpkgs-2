From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita, gnome-text-editor: add darwin support
Date: Tue, 02 Aug 2022 19:33:19 +0000
Message-ID: <184297.c1203131004@nixpkgs.nixlore.dev>
In-Reply-To: <184297@nixpkgs.nixlore.dev>
References: <184297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184297#issuecomment-1203131004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I suspect that is a race on systems with many CPU cores due to improperly declared dependency in Meson files.
