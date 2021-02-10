From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Wed, 10 Feb 2021 00:57:38 +0000
Message-ID: <111396.c776352948@nixpkgs.nixlore.dev>
In-Reply-To: <111396@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#issuecomment-776352948
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a lot of messing around trying to figure out how to actually get the python components to build, I finally discovered it is now only available [in the licensed version](https://www.ovito.org/about/ovito-pro/).

This also explains why the existing python version doesn't actually provide any python libraries. Guess they most sensible thing then to do is just entirely drop the python one.
