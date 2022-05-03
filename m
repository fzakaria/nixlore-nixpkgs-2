From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 03 May 2022 22:08:27 +0000
Message-ID: <124963.c1116708932@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1116708932
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juliosueiras  `1c296e6f3f8d1eff960053b23ce95e115645c2d899a8c3f7810813d91f135e18` all three times i've downloaded it today, once on a different machine

Edit: i found a page saying that nix hashes should be 52 chars long, computed using `nix-hash --flat --base32 --type sha256 UnrealEngine-5.0.1-release.zip`, which gives me the value `062y2cgxj4q8h7vw7a4rv314amhibvlkrcjk02bgy7ld7xpnwa8w`. I put that value in `pkgs/games/ue5/unwrapped.nix` line 43 and now the installation process seems to be proceeding, back to downloading things from Unreal CDN
