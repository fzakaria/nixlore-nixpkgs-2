From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timeline: crashes on file dialog
Date: Mon, 14 Mar 2022 16:42:24 +0000
Message-ID: <164127.c1067046232@nixpkgs.nixlore.dev>
In-Reply-To: <164127@nixpkgs.nixlore.dev>
References: <164127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164127#issuecomment-1067046232
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be a `strictDeps` issue (since it defaults to true for `python3.pkgs.buildPythonPackage`). See similar issue with https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection.
