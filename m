From: "Hexadecimaaal" <Hexadecimaaal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma: Keyboard does not work with Wayland
Date: Wed, 29 Mar 2023 09:43:11 +0000
Message-ID: <223074.c1488276434@nixpkgs.nixlore.dev>
In-Reply-To: <223074@nixpkgs.nixlore.dev>
References: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074#issuecomment-1488276434
X-GitHub-Login: Hexadecimaaal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also reproduces in X11 for me? I am upgrading flake from 5f4e07deb7c44f27d498f8df9c5f34750acf52d2 to 4bb072f0a8b267613c127684e099a70e1f6ff106, and keyboard breaks after login into kde from sddm. I suspect it's not from higher layers since kdeconnect remote input still works somehow. Briefly looked around in journald but nothing in particular came up. I guess it might be from https://github.com/NixOS/nixpkgs/commit/77e09950a6095ca89aad69778ee65d9d5b4db3f2 ? CC @K900
