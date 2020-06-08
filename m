From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pillow: freeze at 6.2.2
Date: Mon, 08 Jun 2020 17:48:06 +0000
Message-ID: <89588.c640777071@nixpkgs.nixlore.dev>
In-Reply-To: <89588@nixpkgs.nixlore.dev>
References: <89588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89588#issuecomment-640777071
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanjs it's more for the python2/3 divide than a major version on a given package. In general we don't want many versions of the same package in python-modules, but if a given interpreter is only able to see one version, then that's alright
