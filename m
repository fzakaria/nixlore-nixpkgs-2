From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.jupyter: uid/gid are not fixed
Date: Sun, 26 Nov 2023 20:40:34 +0000
Message-ID: <175674.c1826890934@nixpkgs.nixlore.dev>
In-Reply-To: <175674@nixpkgs.nixlore.dev>
References: <175674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175674#issuecomment-1826890934
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, I stopped using Jupyter at some point in the past year so wouldn't have the motivation to push a change through. you're welcome to use the code, though; consider the modifications CC0 if that helps.

the interesting things are hardcoding `notebookDir` to `/var/lib/jupyter` and setting `DynamicUser=true` and `StateDirectory="jupyter"`. I think I had to set $HOME for some reason too, though I don't remember why.
