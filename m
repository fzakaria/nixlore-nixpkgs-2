From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox (and maybe other GTK applications) file dialog does not correctly conform to DPI scaling
Date: Sat, 27 Mar 2021 09:39:39 +0000
Message-ID: <115144.c808702800@nixpkgs.nixlore.dev>
In-Reply-To: <115144@nixpkgs.nixlore.dev>
References: <115144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115144#issuecomment-808702800
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I have no idea if `xrdb -query` should say anything, and also — does, say, `gvim` appearance depend on the DPI you set via xrandr? (I am not sure if you can easily spawn a second X session with something minimal like JWM and also test there; I stopped using NixOS specifically because keeping up with the proper way of spawning second X session after systemd update was more work than writing minimal boot scripts)
