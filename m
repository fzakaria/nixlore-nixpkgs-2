From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Mon, 17 Jan 2022 02:03:16 +0000
Message-ID: <152914.c1014070111@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1014070111
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-demo`
![immagine](https://user-images.githubusercontent.com/6931743/149689392-2fcc7176-c075-459b-9f60-cdb8785905e2.png)
`GTK_THEME=Breeze nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-demo`
![immagine](https://user-images.githubusercontent.com/6931743/149689445-cdf57d2f-3fbb-4f73-a55a-101840e92f16.png)

It seems that color themes are simply not passed to GTK 4
