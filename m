From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita fails to open, errors with Segmentation fault
Date: Mon, 25 Sep 2023 23:30:54 +0000
Message-ID: <255372.c1734601273@nixpkgs.nixlore.dev>
In-Reply-To: <255372@nixpkgs.nixlore.dev>
References: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372#issuecomment-1734601273
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I actually found out the issue! Enabling the [`qt`](https://nix-community.github.io/home-manager/options.html#opt-qt.enable) and [`gtk`](https://nix-community.github.io/home-manager/options.html#opt-gtk.enable) settings in Home-Manager! It seems to be because the folders get set to read-only mode so Krita can't edit/access the files
