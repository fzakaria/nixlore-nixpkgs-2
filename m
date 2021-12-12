From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sun, 12 Dec 2021 17:27:02 +0000
Message-ID: <150251.c991937645@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991937645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I was quite surprised that this idea met any opposition.

This is a no-go for me until we have rev mentioning the version.

And this also doesn't take into account that some packages have more involved processes as part of the sdist, such as doing a node build.
