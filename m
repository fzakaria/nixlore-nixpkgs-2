From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.40.2 -> 1.44.1
Date: Fri, 27 Aug 2021 12:30:29 +0000
Message-ID: <135900.c907167167@nixpkgs.nixlore.dev>
In-Reply-To: <135900@nixpkgs.nixlore.dev>
References: <135900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135900#issuecomment-907167167
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we adding a patch instead of just setting `--with-distro`?

From what I understand, we already have `--with-distro=NixOS` but it seems that defining it manually does not define `HAVE_RPM`, `HAVE_DPKG` and `HAVE_PACMAN`. This makes `./configure` fail. I will submit this potential bug upstream.
