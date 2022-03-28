From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: add gnome40Extensions to gnomeExtensions
Date: Mon, 28 Mar 2022 15:50:27 +0000
Message-ID: <166089.c1080821056@nixpkgs.nixlore.dev>
In-Reply-To: <166089@nixpkgs.nixlore.dev>
References: <166089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166089#issuecomment-1080821056
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This should also readd 147 other extensions
> 
> The more interesting question is, how many of those still work on GNOME 42?
> 
> GNOME 40 is at the very end of its life span right now. Originally, the "we overlay both sets" idea was to ease the transition between the releases. Also, those extensions are not lost, since you can still install them from the `gnome40Extensions` set for as long as they keep working.

I only tested `dynamic-panel-transparency` which works with no issue. Also, this change should cause no issues for users since you need to set `org.gnome.shell disable-extension-version-validation true` for it to work. So the behavior should be the same as when you update Ubuntu or some other distro, uncompatible extensions get disabled.
