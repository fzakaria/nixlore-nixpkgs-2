From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2-amis: add release 22.11
Date: Fri, 02 Dec 2022 15:48:10 +0000
Message-ID: <204014.c1335449054@nixpkgs.nixlore.dev>
In-Reply-To: <204014@nixpkgs.nixlore.dev>
References: <204014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204014#issuecomment-1335449054
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Yeah, I think that wouldn't be too bad and will reduce some of the storage costs. At some point I did remove some of the old unreferenced amis (the ones that exists in the account but not in the ec2-amis.nix file), but we can do even more cleaning. As @mweinelt mentioned, for people that would like to deploy from an old release, it should be fairly easy to grab the store path from cache.nixos.org and create an ami using it.
