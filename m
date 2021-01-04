From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-dlna: build failure: needs python >=3.6
Date: Mon, 04 Jan 2021 16:25:32 +0000
Message-ID: <108394.c754073757@nixpkgs.nixlore.dev>
In-Reply-To: <108394@nixpkgs.nixlore.dev>
References: <108394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108394#issuecomment-754073757
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the upstream issue tracker and some python 3 - related issues, it doesn't seem to work with python3.

After a quick try, I failed on the missing `futures` package for python3. It seems this is somewhat hardcoded in the repo: https://github.com/masmu/pulseaudio-dlna/issues/397#issuecomment-611373475

You might want to see if this can be ported to Python 3 to get it working, but trying to get some Python 2 builds working seems to be a dead end.
