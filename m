From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: packages for plugins and themes
Date: Wed, 26 May 2021 21:54:11 +0000
Message-ID: <124383.c849146399@nixpkgs.nixlore.dev>
In-Reply-To: <124383@nixpkgs.nixlore.dev>
References: <124383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124383#issuecomment-849146399
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the package attributes according to wp4nix:
```
nix-shell -p wordpressPackages.plugins.jetpack
```
and for themes:
```
nix-shell -p wordpressPackages.themes.geist
```
Most of the plugins and themes have version tags so that the zip download url is fixed to a specific version.

@ajs124 @mohe2015 The pull request mentioned above looks interesting. It addresses several issues and contains breaking changes, so it's a bigger thing and maybe not so easy to merge? In how far does it relate to packaging of plugins and themes?
