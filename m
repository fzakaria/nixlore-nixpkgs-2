From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: use jdk11
Date: Mon, 18 Jan 2021 22:28:22 +0000
Message-ID: <109832.c762496882@nixpkgs.nixlore.dev>
In-Reply-To: <109832@nixpkgs.nixlore.dev>
References: <109832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109832#issuecomment-762496882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please replace the jre in metabase with jdk11 instead.
> 
> While I see some advantage of specifying the version inside the package, there is also an advantage of specifying it in all-packages.nix.
> 
> There are many other packages that specify the jre/jdk version like this in all-packages.nix, and also when this topic was recently discussed ([discourse.nixos.org/t/package-version-arguments-vs-generic-package-arguments/9071](https://discourse.nixos.org/t/package-version-arguments-vs-generic-package-arguments/9071)) there was no clear preference.
> 
> I'll make the change, but I don't like adding extra round-trips to PR's like this. It discourages contributions without good reason IMHO.

Good to know that and good reason. If we follow that discussion we would need to replace jre with jdk. My main problem was with replacing jre with jdk which is not intuitiv.

But This should be fine right now.
