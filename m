From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Sat, 12 Oct 2024 07:43:54 +0000
Message-ID: <218878.c2408443773@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2408443773
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I haven’t tested this package yet because I didn’t have time but I’ve been using Nextcloud office with the CODE docker image and it’s been working fine. I assume it would be a similar setup with this package. Of course it would be nice to have a one liner config for the Nextcloud server to automatically include and set up CODE. 😊
> > 
> > 
> > May I ask which version of CODE docker image are you using?
> 
> I think this is my active config https://codeberg.org/balint/nixos-configs/src/branch/nextcloud/hosts/vps/nextcloud.nix

Thanks for sharing this! Really appreciated, so now I am sure the package/image is not the cause of the issue in my setup.
EDIT: Nextcloud Office successfully run with the Nixpkgs collabora online package in my double NAT setup, when the CODE port 9980 is tunnelled to outside world and using that URL as WOPI URL.
Thanks for your help!
