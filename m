From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: add wrapGAppsHook
Date: Thu, 23 Jul 2020 03:45:43 +0000
Message-ID: <93459.c662804869@nixpkgs.nixlore.dev>
In-Reply-To: <93459@nixpkgs.nixlore.dev>
References: <93459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93459#issuecomment-662804869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have double wrapper in the postFixup here.
See `You can also pass additional arguments to makeWrapper using gappsWrapperArgs in preFixup hook:` https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks
