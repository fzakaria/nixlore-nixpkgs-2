From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neofetch returns the wrong icon theme
Date: Wed, 20 Jan 2021 10:17:52 +0000
Message-ID: <108903.c763498469@nixpkgs.nixlore.dev>
In-Reply-To: <108903@nixpkgs.nixlore.dev>
References: <108903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108903#issuecomment-763498469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any warnings? Since it actually prints a value I would think that it is not missing `gsettings-desktop-schemas` but GSettings might be using a `memory` backend instead of `dconf` backend your session uses? See also https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-settings.
