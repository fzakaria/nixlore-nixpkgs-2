From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pacman: package does not contain makepkg.conf
Date: Wed, 17 Jun 2020 00:10:45 +0000
Message-ID: <90650.c645073153@nixpkgs.nixlore.dev>
In-Reply-To: <90650@nixpkgs.nixlore.dev>
References: <90650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90650#issuecomment-645073153
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does contain the file, you just need to put it in your system's `/etc/`.

On NixOS you could do something like this: 

```Nix
  environment.etc."makepkg.conf".source = "${pkgs.pacman}/etc/makepkg.conf";
```
