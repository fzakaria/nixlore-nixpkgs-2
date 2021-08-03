From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Tue, 03 Aug 2021 02:57:58 +0000
Message-ID: <111570.c891477988@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-891477988
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the proper way to configure multiple phpfpm pools in NixOS?  According to phpfpm doc they say you need a seperate user for each pool.  I've done just fine running multiple pools with same user in nixos in the past, but recently it's causing problems with some of the web software I'm running that requires its own pool per site.  When I create a new user/group for each pool and set the to run phpfpm, I run into lots of permission problems between accessing the socket and writing files to the webdirectory.
