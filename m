From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: disable ffado support when cross compiling
Date: Tue, 11 Jul 2023 09:26:08 +0000
Message-ID: <242782.c1630474281@nixpkgs.nixlore.dev>
In-Reply-To: <242782@nixpkgs.nixlore.dev>
References: <242782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242782#issuecomment-1630474281
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last time I checked it wouldn't build without it...

That's due to us force enabling all meson auto features. https://github.com/NixOS/nixpkgs/blob/b142b9fb5cd3babb9efde0689e9234e2896a460c/pkgs/development/tools/build-managers/meson/setup-hook.sh#L15

But they can still be disabled individually.
