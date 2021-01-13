From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: propose exporting headers to $out/usr/include
Date: Wed, 13 Jan 2021 01:08:06 +0000
Message-ID: <109078.c759136337@nixpkgs.nixlore.dev>
In-Reply-To: <109078@nixpkgs.nixlore.dev>
References: <109078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109078#issuecomment-759136337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For each of them, we are either patching Makefile before build, or moving to upper level after.

I was more thinking about maintaining compatibility with packages we currently overwrite. Not sure if it is worth the effort and if there are only 5 or 10 of them we can also fix them up really quick but if like 500 packages have that patch it could take us a little longer. 

> Here is a solution that we keep the /usr prefix, and link include -> usr/inculde lib -> usr/lib to follow common rules.

I would be fine with that but I am not a core darwin maintainer.
