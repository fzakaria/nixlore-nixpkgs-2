From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 13:06:18 +0000
Message-ID: <136095.c907788601@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907788601
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was not able to build this due to hash mismatch, do you have any ideas?
> > ```
> > hash mismatch in fixed-output derivation '/nix/store/c42qs1hhrfpfkmghdmi2j9pzj21nwql9-source':
> >   wanted: sha256:0l8ikalkqgz3p0s96a6i396s1cm59prwxk8axjs99vvjipi6gh5n
> >   got:    sha256:1an5hima94ldirj6p42vwwr8c94c9if0m3kspxhvgr7zl57yc5pr
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > So things probably should be `sha256 = "sha256-+RbmT6H/5Ldhv3qOClxMjCSGMudbkGtkjo2SpGqExao=";`
> 
> weird, I was able to build with the current hash.

You were right, changing 1 char in the hash brought me the following hash.
