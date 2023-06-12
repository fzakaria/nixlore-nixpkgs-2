From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use slack on Ubuntu
Date: Mon, 12 Jun 2023 09:13:54 +0000
Message-ID: <215472.c1586927686@nixpkgs.nixlore.dev>
In-Reply-To: <215472@nixpkgs.nixlore.dev>
References: <215472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215472#issuecomment-1586927686
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slack is not in home-manager `programs` but I can confirm that slack 'just works' on ubuntu with `home.packages = with pkgs; [ slack ]; };` in `~/.config/home-manager/home.nix`
