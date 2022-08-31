From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhewm3: 1.5.1 -> 1.5.2
Date: Wed, 31 Aug 2022 18:26:21 +0000
Message-ID: <179040.c1233273526@nixpkgs.nixlore.dev>
In-Reply-To: <179040@nixpkgs.nixlore.dev>
References: <179040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179040#issuecomment-1233273526
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not run for me. But before this update also did not run. @MP2E would be nice if you had a look.
> 
> ![image](https://user-images.githubusercontent.com/5861043/175783549-e1ef2ad8-912b-4629-9fab-9ae25a0ef192.png)

Works for me by using the build method as described above:
nix-build -A dhewm3 https://github.com/r-ryantm/nixpkgs/archive/b6ed63463dd43f51046e584fe1280ca34bfab83f.tar.gz

@superherointj are you sure that this not have something to do with your path (for the gamefiles)?
In your screenshot the log says: "Current search path: /home/intj//.config/dhewm3/base" (with double slash after "intj").

I'm asking, because I get the exactly same issue as you, if I rename my (working) gamefiles-path to something else as: "/home/{user}/.config/dhewm3/base".
