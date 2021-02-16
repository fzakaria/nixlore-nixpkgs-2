From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: create symlink manually
Date: Tue, 16 Feb 2021 21:52:06 +0000
Message-ID: <107781.c780140764@nixpkgs.nixlore.dev>
In-Reply-To: <107781@nixpkgs.nixlore.dev>
References: <107781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107781#issuecomment-780140764
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #108356 (or vice-versa), where I addressed this issue using `ln -sf ${lib.getBin systemsettings}/bin/systemsettings5 $out/bin/kinfocenter` in `preFixup` in 64e191c9ee3786a748d9c2d9a63507161b4b8256
