From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Mon, 01 May 2023 19:06:04 +0000
Message-ID: <229337.c1530087571@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-1530087571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That gets me a python interpreter with these two libraries in the `PYTHONPATH` and coincidentally `pylsp` in the `PATH`. 

But it also installs python into my environment and pollutes the python instance with those libraries.

I kinda want our pylsp package to be an extensible, but otherwise self-contained application.
