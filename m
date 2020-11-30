From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Mon, 30 Nov 2020 19:34:48 +0000
Message-ID: <105052.c735995946@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-735995946
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was installing it with nix-env.
Following your advice, I enabled the evolution-data-server option and now it works, I didn't know that it was mandatory to have this option so I did not enable it.

Just to know why this has to be enabled, is it not possible to install Evolution without its data server as a standalone application? 
This would be much more practical for the user as he would only have to install the app with nix-env or home-manager instead of enabling an option in the NixOS config. Also, users using nix on another distro would also be able to install Evolution.

Also, is enabling the evolution-data-server option mentioned in some documentation?

For Korganizer, there is no equivalent option on nixos so I don't know how to install it, but at least I now have a mail and calendar client :wink:  thanks @symphorien :blush:
