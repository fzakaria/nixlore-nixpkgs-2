From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug option for GVfs
Date: Sat, 08 Jul 2023 13:16:00 +0000
Message-ID: <242278.c1627265892@nixpkgs.nixlore.dev>
In-Reply-To: <242278@nixpkgs.nixlore.dev>
References: <242278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242278#issuecomment-1627265892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest solution is probably replacing `$(find /usr/lib* -name gvfsd 2>/dev/null)` `$(nix-build ~/path/to/nixpkgs -A gnome.gvfs)/libexec/gvfsd`.
