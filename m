From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Tue, 23 Nov 2021 12:54:41 +0000
Message-ID: <108008.c976489861@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-976489861
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asdfasdf You're right that including aqtinstall is a vestigal remains
of an old attempt.  Thank goodness nix is lazy and doesn't compile what
we don't use :-)

What I wound up doing is running aqtinstall on my local machine, seeing
what files it downloaded, and hard coded those URLS into lines 40 and
45.  I probably could have used a variable to hold the specific qt
version so that it would be easier to update, but I was lazy and figured
that I'd have to manually update the hashes anyway.
