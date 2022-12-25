From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 25 Dec 2022 15:13:19 +0000
Message-ID: <192285.c1364696637@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1364696637
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > [K900@8680298](https://github.com/K900/nixpkgs/commit/86802981ba642c284e2bd7022071b43c9b72a770) seems to fix it, but also maybe we should just symlink that stuff instead of copying it?
> > 
> > 
> > Symlinking would be an option, but that might break confinement.
> 
> Couldn't the store paths for the frontends be allowed into the sandbox? Presumably we know them already.

Is there a canonical way to recursively collect all dependencies of a derivation? That would allow us to construct a list of store paths to include, even with a custom derivation.
