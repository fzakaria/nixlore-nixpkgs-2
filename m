From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove orphaned packages
Date: Thu, 21 Jan 2021 10:11:50 +0000
Message-ID: <110179.c764527801@nixpkgs.nixlore.dev>
In-Reply-To: <110179@nixpkgs.nixlore.dev>
References: <110179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110179#issuecomment-764527801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 I know you asked Kampka to do this, but IMO this is a bad idea as long as we don't have popcon-like information about which packages are used. For instance, I know that `mdadm` was maintainer-less when I noticed it had last been updated since a quite long time ago when looking into a bug, and at that time I “took over” maintainership (though in practice it's not like mdadm is very active a project anyway so I haven't been doing that much).
> 
> All that to say, IMO even orphaned packages have some potentially significant value, at least so long as there are no known security vulnerabilities in them — removing them when there's no longer any maintainer listed basically means that we decide that nixpkgs is only a distribution for people who do maintain packages.

They also create work if we do treewide refactoring i.e. updating a central library that might break some other packages i.e. https://github.com/NixOS/nixpkgs/pull/109113 I asked on discourse if anyone wants to keep any of these packages. Also they make nixpkgs-review slower.
