From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive segfaults
Date: Mon, 17 Oct 2022 20:53:21 +0000
Message-ID: <145198.c1281481665@nixpkgs.nixlore.dev>
In-Reply-To: <145198@nixpkgs.nixlore.dev>
References: <145198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145198#issuecomment-1281481665
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem with PolyMC.
when i set my qt5 config to
```
qt5.platformTheme = "gtk2";
qt5.style = "gtk2";
```
it segfaults after a while of being in a specific menu
when i set it to
```
qt5.platformTheme = "gnome";
qt5.style = "adwaita-dark";
```
it doesn't crash
see https://github.com/PolyMC/PolyMC/issues/1212
