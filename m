From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.geary: The name org.freedesktop.secrets was not provided by any .service files
Date: Mon, 02 Nov 2020 18:26:31 +0000
Message-ID: <102487.c720646399@nixpkgs.nixlore.dev>
In-Reply-To: <102487@nixpkgs.nixlore.dev>
References: <102487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102487#issuecomment-720646399
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm on edb26126d98bc696f4f3e206583faa65d3d6e818 under gnome 3 but with gnome-keyring disabled. That's the thing: you need a secrets daemon alongside geary because geary doesn't store credentials on its own. ([source](https://wiki.gnome.org/Apps/Geary/FAQ#line-44)) Note that if you install Geary using `programs.geary.enable` it tries to pull in gnome-keyring. What exactly would be the expected behavior in your opinion?
