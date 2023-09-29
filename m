From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Hyprshot
Date: Fri, 29 Sep 2023 23:29:07 +0000
Message-ID: <250853.c1741579359@nixpkgs.nixlore.dev>
In-Reply-To: <250853@nixpkgs.nixlore.dev>
References: <250853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250853#issuecomment-1741579359
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of that project until now. It seams great to be able to deal with dependencies in a nix-y way.
Now I want to look into it and explore it. A lot of projects could benefit from it.

I was approaching the problem using [this post](https://discourse.nixos.org/t/packaging-a-bash-script-issues/20224/3?u=11453ab5) as a reference. Hope is not much of crime....

I've kinda finished writing my derivation _(I only need to check if it works and properly fill all metadata if possible)_.

I'm a bit stuck since following the nixpkgs manual on packaging I cannot get my derivation to build. Nothing happens if I try `nix-build -A hyprshot`. What could be causing this?
