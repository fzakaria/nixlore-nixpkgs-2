From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.5.50499 -> 3.8.6.50504
Date: Fri, 25 Aug 2023 18:29:30 +0000
Message-ID: <233044.c1693773019@nixpkgs.nixlore.dev>
In-Reply-To: <233044@nixpkgs.nixlore.dev>
References: <233044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233044#issuecomment-1693773019
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hellwolf Thank you very much for your work on this!
> 
> I am running nix on Fedora Silverblue and I was getting this error when running `insync start`
> 
> Doing a little bit of googling I found [NixGL](https://github.com/guibou/nixGL) which may be necessary for people running nix on something other than NixOS.
> 
> After doing `nix-channel --add https://github.com/guibou/nixGL/archive/main.tar.gz nixgl && nix-channel --update ; nix-env -iA nixgl.auto.nixGLDefault`
> 
> I was able to get insync running with
> 
> `nixGL insync start`
> 
> However, while an entry shows up in the KDE systemtray for Insync, there's no icon there. I can open up the insync app window if I right click on the entry in the systemtray, but it would be nice if I could get an icon to show up.
> 
> If anyone knows how to address that, please chime in.
> 
> Thanks again!

Thanks for the information. That is interesting, I haven't heard that before. Could it be Fedora Silverblue specific? 

Also re icon not shown issue, it had been reported here: https://github.com/NixOS/nixpkgs/issues/244813
