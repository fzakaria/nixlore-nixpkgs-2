From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 26 Dec 2021 05:55:12 +0000
Message-ID: <95831.c1001110407@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1001110407
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We also might want to default www-address=127.0.0.1 in /etc/rstudio/rserver.conf, disallowing remote login by default. (I prefer to create an SSH tunnel rather than to run rstudio-server on the network.)
> 
> This would really be my preference too, but it would differ from the default upstream. I'm happy to do this for extra security if the change in behaviour isn't going to unduly confuse rstudio users.

In my opinion, if the rstudio user is enabling and configuring the NixOS module themselves, they ought to be able to find the relevant setting in the NixOS options (we could note in the help for this option that the default only allows local connections), while if a sysadmin or analyst is configuring it for end users, then that administrator should communicate the situation to them.
