From: "pxp9" <pxp9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not Uninstall Gnome-Tour
Date: Fri, 08 Jul 2022 10:53:23 +0000
Message-ID: <180503.c1178847413@nixpkgs.nixlore.dev>
In-Reply-To: <180503@nixpkgs.nixlore.dev>
References: <180503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180503#issuecomment-1178847413
X-GitHub-Login: pxp9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works.
> 
> ` environment.gnome.excludePackages = with pkgs; [ gnome-tour gnome.yelp ];`

After doing this commands 
```bash
sudo nvim /etc/nixos/configuration.nix # editing that line that works for you 
sudo nix-channel --update
sudo nixos-rebuild switch
```
gnome tour still in my system.
Do i need to do something more ? @zendo 
![Screenshot from 2022-07-08 12-56-27](https://user-images.githubusercontent.com/48651252/177979404-fc3f973d-a58e-4499-88e9-1544f6aae0ea.png)

Maybe that ballon is not Gnome tour but i think it is.
