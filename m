From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Mon, 21 Nov 2022 09:35:44 +0000
Message-ID: <181422.c1321765478@nixpkgs.nixlore.dev>
In-Reply-To: <181422@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#issuecomment-1321765478
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one last improvement that was made in the other PR that I did not manage to get in here - is that in the current form this pollutes the `.nix-profile` folder with game files (it just copies them to `$out`), those ideally should be in `$out/share/starsector`
