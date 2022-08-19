From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper fails to launch
Date: Fri, 19 Aug 2022 23:26:45 +0000
Message-ID: <187508.c1221167311@nixpkgs.nixlore.dev>
In-Reply-To: <187508@nixpkgs.nixlore.dev>
References: <187508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187508#issuecomment-1221167311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like it is improperly packaged. https://github.com/NixOS/nixpkgs/blob/287e8bfb2dc42c15836c458b5a7adc1eef17181a/pkgs/os-specific/linux/piper/default.nix#L20 should contain `librsvg` and `strictDeps = false;` should be passed to `mkDerivation` as per https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection.
