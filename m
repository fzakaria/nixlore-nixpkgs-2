From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Sun, 15 Jan 2023 11:55:36 +0000
Message-ID: <210824.c1383130558@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#issuecomment-1383130558
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may be obvious to GTK folks, but why is this change something we want? 

To manage system-wide gtk configuration declaratively by `environment.etc`. Potentialy it would be nice to write a module for this in the Future

> And was this tested at all, even if on master?

This was tested on the nixos-unstable branch and then rebased onto master. Source: I was sitting next to the author when he did.
