From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: meeting recordings have no sound
Date: Fri, 17 Jul 2020 19:50:04 +0000
Message-ID: <93341.c660307322@nixpkgs.nixlore.dev>
In-Reply-To: <93341@nixpkgs.nixlore.dev>
References: <93341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93341#issuecomment-660307322
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to test on NixOS is to enable `services.flatpak` and install the Flatpak package from here: https://flathub.org/apps/details/us.zoom.Zoom

If the Flatpak package also does not work, we may be able to rule out the package itself, but not necessarily vice-versa.
