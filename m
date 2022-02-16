From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ipython is failing on x86_64-darwin (master)
Date: Wed, 16 Feb 2022 10:11:47 +0000
Message-ID: <160133.c1041324575@nixpkgs.nixlore.dev>
In-Reply-To: <160133@nixpkgs.nixlore.dev>
References: <160133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160133#issuecomment-1041324575
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure it seems unnecessary. But stubbing them out this way doesn't seem very useful.
It seems more honest to disable all tests involving pbpaste/pbcopy.
Alternatively we could stub them out with an identical interface and have them store the "clipboard" in a temporary file or something.
