From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20201107 -> 20220308
Date: Thu, 17 Nov 2022 19:35:34 +0000
Message-ID: <163439.c1319109326@nixpkgs.nixlore.dev>
In-Reply-To: <163439@nixpkgs.nixlore.dev>
References: <163439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163439#issuecomment-1319109326
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `Core python package 'pkg_resources' not found: Cannot discover plugins`
>
> That is part of setuptools python package.

Should that be added? As is there’s a popup error message every time I open FontForge.

I’m inclined to just add it myself but it’s not clear to me how it should interact with `withPython`.
