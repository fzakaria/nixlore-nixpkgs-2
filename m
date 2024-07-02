From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 02 Jul 2024 10:00:27 +0000
Message-ID: <244803.c2202613180@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-2202613180
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Pablito2020
> 
> > ```
> > $ chmod -R 0777 /data
> > ```
> 
> Please **never** do that! Are you aware of the consequences? It should be owned by the `immich` user & group only, without allowing every users accessing it.

Yes, I am aware of the consequences of giving rwx access to all users of the machine, it was just for getting it to work, someone should add the privileges to the systemd-service inside the module. 

I was just trying to tell what's missing inside the module for making it work on the first try.

I am sorry if my comment wasn't clear.
