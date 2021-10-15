From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: clean up fedorahosted.org URLs
Date: Fri, 15 Oct 2021 16:08:23 +0000
Message-ID: <139977.c944421292@nixpkgs.nixlore.dev>
In-Reply-To: <139977@nixpkgs.nixlore.dev>
References: <139977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139977#issuecomment-944421292
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the merge.

There are two packages that reference fedorahosted URLs that are used by `python27Packages.nixpart0` (`pkgs/tools/filesystems/nixpart/0.4/`). I can't build nixpart either way, so I didn't touch them.

Besides that:

* `pythonPackages.suds` has a fedorahosted `meta.homepage` (and is also marked broken). Upstream's last release was in 2010 and they haven't updated their homepage links. Source is fetched from PyPI
* `pythonPackages.offtrac` also has a fedorahosted `meta.homepage`. Upstream last released in 2013, and also hasn't updated their homepage links, and is also fetched from PyPI.
