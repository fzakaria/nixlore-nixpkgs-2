From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ati_drivers_x11: remove
Date: Sun, 23 May 2021 13:28:16 +0000
Message-ID: <123602.c846563456@nixpkgs.nixlore.dev>
In-Reply-To: <123602@nixpkgs.nixlore.dev>
References: <123602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123602#issuecomment-846563456
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation seems to fail here when trying to build a system with `documentation.nixos.includeAllModules = true;`. Currently investigating why.

EDIT: nvm, it's apparently related to another module I wrote, sorry for the noise!
