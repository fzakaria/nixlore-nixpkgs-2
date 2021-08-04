From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Wed, 04 Aug 2021 08:48:26 +0000
Message-ID: <130218.c892482215@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-892482215
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure I think it should be that strong as to completely prefer the curernt `$PATH`. Maybe just prepend `/run/wrappers/bin` conditionally on a package flag? I would even support it being on by default.
