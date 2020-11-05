From: "jakubdaniel" <jakubdaniel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 05 Nov 2020 15:40:34 +0000
Message-ID: <101864.c722457298@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-722457298
X-GitHub-Login: jakubdaniel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what I am doing but following a blog post over at [reflexivereflection.com](https://reflexivereflection.com/posts/2015-02-28-deb-installation-nixos.html) and the [nixos wiki](https://nixos.wiki/wiki/Packaging/Binaries#The_Dynamic_Loader) about deb packages in nixos lead me to [nordvpn.nix](https://github.com/NixOS/nixpkgs/files/5495236/nordvpn.nix.txt) and [builder.sh](https://github.com/NixOS/nixpkgs/files/5495343/builder.sh.txt)

```
nix-env -f nordvpn.nix nordvpn
sudo nordvpnd # this complains about public keys
nordvpn # prints help, anything else does not work due to nordvpnd not running
```
