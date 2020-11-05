From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Thu, 05 Nov 2020 21:19:00 +0000
Message-ID: <102594.c722651326@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-722651326
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this doesn’t fix #98009 (am I testing it correctly?):
``` sh
nix-shell -E 'let pkgs=import (fetchTarball {url="https://github.com/NixOS/nixpkgs/archive/d06a89efc918154353af5fe74d1be5b43d48f79a.tar.gz";}) {}; in pkgs.mkShell {buildInputs = [pkgs.vlc];}' --run vlc
```
![2020-11-05 23-17-32](https://user-images.githubusercontent.com/799353/98297539-385f9400-1fbd-11eb-99a8-f1e7d2c66ec1.png)
