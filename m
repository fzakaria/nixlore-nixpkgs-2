From: "alan-strohm" <alan-strohm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: expose services.restic.package option for restic backup module
Date: Wed, 27 Jul 2022 17:42:38 +0000
Message-ID: <176314.c1197093374@nixpkgs.nixlore.dev>
In-Reply-To: <176314@nixpkgs.nixlore.dev>
References: <176314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176314#issuecomment-1197093374
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a very common option to many services.  You can see a list here:
https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=package

In the past, I've seen it used to select different major versions of a package or different patched versions.  I suppose that's what overlays are for, but the package option has a better UI (easier to discover, etc.). 

In general it's a good escape hatch.  I already have a wrapped version of restic which sets up all the credentials properly.  I could use the services's credential options, but it's easier to just reuse my wrapped package that already takes care of it.
