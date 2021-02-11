From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/disnix nixos/dysnomia: drop modules
Date: Thu, 11 Feb 2021 17:40:55 +0000
Message-ID: <110799.c777668642@nixpkgs.nixlore.dev>
In-Reply-To: <110799@nixpkgs.nixlore.dev>
References: <110799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110799#issuecomment-777668642
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Typically raising issues in the corresponding repositories (e.g. Dysnomia and Disnix) is much more effective for me than searching in the already huge list of Nixpkgs issues. This is much easier to see and filter for. I regularly check, but for example after a period of inactivity (e.g. a holiday) it is really difficult to catch up again.

I guess I missed this issue completely, because at the time it was raised (e.g. over 450 days ago), I was probably away from my keyboard for somewhat long period of time.

@tomberek  I think this issue is not specific to Disnix alone and maybe requires a broader discussion in the future. For example, with Hydra, we have a similar problem. Furthermore, the Hydra NixOS module was also originally managed outside the Nixpkgs repository, but was eventually added to Nixpkgs/NixOS because there was no convenient way to refer to NixOS modules that reside elsewhere.

I believe (when the time is right), Nix flakes will be the way forward so that Nixpkgs/NixOS no longer becomes a gigantic repository that has so many packages in it that all should follow the same release cycle.

Anyway, l'll make sure that the functionality gets restored. This should not be too much of a problem.

Hopefully, we can still keep the mutable systemd directory option included. For other reasons than the fact that some tools use it, I also believe it is a useful feature -- maybe we can "productize" it by mentioning it in the Nixpkgs/NixOS manual, instead of removing it. For me personally, it also a good development/debugging feature. Removing it requires you to always deploy a new NixOS confguration or package in the system profile.
