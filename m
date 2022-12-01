From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 12:54:23 +0000
Message-ID: <201859.c1333722575@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333722575
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which distros actually dropped Python 2 from its repositories? 

Red Hat, around 2020 I think. The strategy was:

> The python2 package and all its subpackages will be removed from Fedora 32.
> A legacy python27  package for developers and users will be provided.
> All packages in Fedora that need Python 2 to run will be removed from Fedora 32 regardless of their dependencies.
> All packages in Fedora that need Python 2 to build will be removed from Fedora 32 regardless of their dependencies.

> Seeing other distros like Debian they still plan to keep Python 2

Yes, but they did remove all python2 packages and stopped building software with it, unlike NixOS.
I think it's ok to keep around a python27 package (proparly marked as unsafe/vulnerable/whatever), but nothing else should touch it.
