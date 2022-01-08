From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.2: crash when clicking systray icon
Date: Sat, 08 Jan 2022 00:48:29 +0000
Message-ID: <126929.c1007846079@nixpkgs.nixlore.dev>
In-Reply-To: <126929@nixpkgs.nixlore.dev>
References: <126929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126929#issuecomment-1007846079
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laikq Are you still having this issue?

I ran into a very similar behavior with a similar crash! In my case I had nextcloud-client installed via `nix-env`. 
The printout also told me "Failed to create OpenGL context for format QSurfaceFormat..."

However, when installing nextcloud-client via `nix-shell -p` (without any other changes) it worked for me without any crashes. 

~~*I am thinking of creating a new issue detailing my findings, also this specific issue is a bit old and might not get updated.*~~

~~I had no idea that a program could behave differently when installed via `nix-env -iA` vs `nix-shell -p` or globally in `configuration.nix`...~~

~~Can anybody else reproduce this behavior? (crashes/opengl errors when installed via `nix-env`)~~
I am no longer able to reproduce it (see latest comment from me).
