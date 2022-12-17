From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i3lock: i3lock program with u2fSupport option
Date: Sat, 17 Dec 2022 00:34:29 +0000
Message-ID: <205578.c1355878240@nixpkgs.nixlore.dev>
In-Reply-To: <205578@nixpkgs.nixlore.dev>
References: <205578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205578#issuecomment-1355878240
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be `programs.i3lock` and have a `u2fSupport` option? I feel like this is a very small module for a very trivial thing that can be documented but I have no strong feeling.

There would be no need for you to use it as a program instead of package, which could be confusing, i3lock works just fine as a package when you don't want the u2fSupport. 
I do agree that it would probably be better for documentation but it would also make it 2 step process to enable first enable i3lock program which would have no other effect then adding i3lock into your pkgs and then enabling suboption u2fSupport which would wrap it and enable the  u2f.

I feel like that could be confusing instead of being more documenting but that's just how I feel about it, but that's just me so if you think the other way would be better I can definitely change it.

PS: 
I also wished to make this work with option for choosing your i3lock package for example: i3lock-color etc..
But every package has different binary name :( not sure if there is any workaround but it would be also nice to have.
