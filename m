From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 12 Nov 2023 05:02:37 +0000
Message-ID: <247766.c1807004280@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1807004280
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I overlayed gnome in my flake 
nixpkgs.overlays = [
            (self: super: {
              gnome = gnomeNixpkgs.legacyPackages.x86_64-linux.gnome;
            })
          ];
and ran into this problem 
by test meant try out my bad.
