From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: fix hardcoded flatpak path in launchers
Date: Thu, 24 Nov 2022 21:22:49 +0000
Message-ID: <200873.c1326843729@nixpkgs.nixlore.dev>
In-Reply-To: <200873@nixpkgs.nixlore.dev>
References: <200873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200873#issuecomment-1326843729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not realize this is necessary for `libflatpak`. I think I would prefer returning the [pkgs/development/libraries/flatpak/use-flatpak-from-path.patch](https://github.com/NixOS/nixpkgs/pull/141913/files#diff-4235731f8c1a4249d0ea01f72bfebb8881e0fe4a54c994ee5ac02ccfbb59031e) instead of using `FLATPAK_BINARY` in every consumer.
