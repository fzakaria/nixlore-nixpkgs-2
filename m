From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:07:57 +0000
Message-ID: <123896.c851006235@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-851006235
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Been thinking about the non-headless mode of pantalaimon. Wouldn't this mode fit better in something like home-manager? Or are there examples in nixpkgs of user-services supporting the use-case of multiple users logging in, starting a service and not conflicting with each other (ports, directories, ...)?

Probably hm is a better option

> Then we could add a note to the pantalaimon service definition pointing to home-manager (and maybe rename it to services.pantalaimon-headless to make it obvious) and remove the user/group options and make the generated services always use DynamicUser=true.

Renaming the modules sounds good, and adding a pointer to hm as well.
