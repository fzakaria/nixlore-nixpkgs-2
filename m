From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 09:59:04 +0000
Message-ID: <196994.c1286733223@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286733223
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >I would suggest leaving it `default.nix` as it belongs to the package itself (and not necessarily the wrapper)
> 
> It's about superficial additions just to launch the code in various environments, and seems prone to future breakage if the naming scheme drifts, that would be nice to fix without rebuilds for testing…
> 

That's a good point. I haven't thought of that. Changes in `.desktop` file have been rare upstream so I wouldn't expect a name drift soon. 
Maybe we should keep that idea for another PR and first merge this one to fix the existing issue of the desktop files not working?
