From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: replace radare2+jq with readelf+awk+sha256sum
Date: Thu, 28 May 2020 20:14:44 +0000
Message-ID: <89122.c635579526@nixpkgs.nixlore.dev>
In-Reply-To: <89122@nixpkgs.nixlore.dev>
References: <89122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89122#issuecomment-635579526
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the issue fixed when you replace `binutils` with `binutils-unwrapped` in the `default.nix`?

Yup works perfectly now.

And I tested all of my appimage packages and they work perfectly. The PR is perfect with the change.
