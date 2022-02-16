From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Wed, 16 Feb 2022 03:09:37 +0000
Message-ID: <159612.c1041050013@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1041050013
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strip` would shave 27 MB from `libwebkit2gtk-4.1.so.0.0.5` and `libjavascriptcoregtk-4.1.so.0.0.5`. We could probably save truckloads of space with some stdenv-wide equivalent of Debian’s `dh_strip`.
