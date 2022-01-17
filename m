From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Mon, 17 Jan 2022 01:04:34 +0000
Message-ID: <152914.c1014020839@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1014020839
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GTK_THEME=Breeze nix-shell -I nixpkgs=channel:nixos-unstable -p gtk3.dev --run gtk3-widget-factory`
![immagine](https://user-images.githubusercontent.com/6931743/149685650-30e17f0a-d6c0-470c-8d93-53a333669457.png)

`nix-shell -I nixpkgs=channel:nixos-unstable -p libadwaita.devdoc --run adwaita-1-demo`
![immagine](https://user-images.githubusercontent.com/6931743/149685757-8f05c105-6e36-4f90-9c7f-2be7077ddb13.png)

Of note that Adwaita's "Dark mode" do not change the colors unlike without `GTK_THEME=Breeze`
