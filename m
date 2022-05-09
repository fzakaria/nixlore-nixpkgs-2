From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Mon, 09 May 2022 19:22:10 +0000
Message-ID: <172032.c1121484074@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#issuecomment-1121484074
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @doronbehar
> 
> > 
> 
> > Something like:
> 
> > 
> 
> > ```
> 
> > beets.override { 
> 
> >   pluginOverrides = { 
> 
> >     extrafiles = {
> 
> >       enable = true;
> 
> >       propagatedBuildInputs = [ beetsPackages.beets-extrafiles ];
> 
> >     };
> 
> >     convert.enable = false;
> 
> >   };
> 
> > }
> 
> > ```
> 
> 
> 
> This is nontrivial from just reading the code if may I say. Could you please document this? If not in official documentation, at least in a comment?

Added some info in a comment.
