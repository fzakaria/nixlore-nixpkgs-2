From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Geforce Now
Date: Sun, 20 Sep 2026 18:37:01 +0000
Message-ID: <197983.c5751802806@nixpkgs.nixlore.dev>
In-Reply-To: <197983@nixpkgs.nixlore.dev>
References: <197983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197983#issuecomment-5751802806
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official flatpak version is there : https://www.nvidia.com/en-us/geforce-now/download/#:~:text=Linux,Download

It would be tedious to unpack and maintain in nixpkgs, given it's completely close source and only distributed as a flatpak, so we can't build from source

You can use https://wiki.nixos.org/wiki/Flatpak#Declarative to declaratively manage flatpaks, though
