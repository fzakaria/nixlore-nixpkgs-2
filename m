From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Tue, 18 Jan 2022 17:16:46 +0000
Message-ID: <148479.c1015635230@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1015635230
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build commit 3a768c3e7f00866d48f1cdd5f5e23911cd987569 with `nix-build -A vcv-rack` and it produced a Rack 2.0.6 binary that worked well for me, with zenity dialogs and everything. Not sure why I didn't get the same linker error @tasmo did. @tasmo, were you building from the same git ref and with the same nix-build command?

I did try deleting the symlink to the build result and clearing my nix cache to force a fresh build, and it still worked.
