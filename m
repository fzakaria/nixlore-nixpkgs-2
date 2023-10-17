From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 17 Oct 2023 12:31:45 +0000
Message-ID: <239909.c1766323771@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766323771
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I assume the issue here is either that `qt5ct` only works when added to `environment.systemPackages` (but doesn't work with the Home-Manager equivalent, `home.packages`)...

This also explain why it also doesn't work with `nix-shell -p qt6Packages.qtstyleplugin-kvantum qt6ct`, because the issue seems to be at user profile level.
