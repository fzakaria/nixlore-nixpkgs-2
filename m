From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KWinFT: a kwin fork focused on performance, maintance, wayland/wlroots
Date: Fri, 28 Oct 2022 05:19:15 +0000
Message-ID: <158827.c1294470810@nixpkgs.nixlore.dev>
In-Reply-To: <158827@nixpkgs.nixlore.dev>
References: <158827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158827#issuecomment-1294470810
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress packaging it in https://github.com/InternetUnexplorer/kwinft-overlay, but it's not working yet unfortunately. At a minimum, I still need to copy [this patch](https://github.com/NixOS/nixpkgs/blob/7606968ba40a1457681716814a0d707f063f8269/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch) and figure out why [this is needed](https://github.com/InternetUnexplorer/kwinft-overlay/blob/5d165dd5dbe0e8ff2a12e523dea233d4ea2c8be5/kwinft/default.nix#L30-L31) (maybe a bug in upstream?). The overlay itself might also be done incorrectly. Anyway, while I don't have the time/energy to get it working right now, feel free to use any of the stuff there if you want to try!
