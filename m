From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 11:01:44 +0000
Message-ID: <160682.c1045991675@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045991675
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is better to add a released note for this. However, the number of users is few, so it may not be a good idea. 
IMO, this issue is enough. 

> 
> On Feb 19, 2022, at 18:20, Elliot ***@***.***> wrote:
> 
> ﻿
> Shortly, there is no builtin schema from librime in the master branch. You have to config them manually. So this is not a bug.
> 
> 1. The reason why other distrubtion has default schemas such as archlinux is that the maintainers add extra dependencies or files into these packages.
> 
> 2. The reason why NixOS 21.11 has default schemas is that `brise` isn't removed in this branch. But it is deprecated and there is no default schemas in the future releases of nixos.
> 
> 3. The librime isn't released with default schemas now.
> 
> 4. You should use plum or manually install schemas and config them.
> Very thanks, I successfully used fcitx5-rime after manually downloading the files needed by librime via plume. Maybe this information can be put in the fcitx5-rime/default.nix's comments?
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you were mentioned.
