From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: unbreak on darwin
Date: Mon, 30 May 2022 16:02:27 +0000
Message-ID: <175471.c1141309152@nixpkgs.nixlore.dev>
In-Reply-To: <175471@nixpkgs.nixlore.dev>
References: <175471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175471#issuecomment-1141309152
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have access to an x86_64-darwin machine

You don't need a x86_64-darwin machine, you can override system via `--option system x86_64-darwin` (works both for nix-shell and nix-build).
