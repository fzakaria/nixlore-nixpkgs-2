From: "Bazzo10" <Bazzo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Mon, 14 Dec 2026 03:14:10 +0000
Message-ID: <160289.c7686337515@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-7686337515
X-GitHub-Login: Bazzo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing hapenning to me. It gets stuck at random numbers, and never finishes

❯ nix-shell shell.nix --run 'bash packaging/appimage.sh'
[1/0/1 copied (72.8/208.1 MiB), 14.3/37.2 MiB DL] fetching source from https://cache.nixos.org
