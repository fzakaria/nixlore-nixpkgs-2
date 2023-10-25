From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Wed, 25 Oct 2023 11:36:54 +0000
Message-ID: <204371.c1779073401@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1779073401
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Newer Nix versions are full of regressions
> 
> You are just saying that without any context or referencing any issue(s) or problems. We have nothing concrete here, just some vague statement that newer versions are supposedly unusable despite many many people using them daily and it seems to somehow work for them. Could someone at least link one issue or problem that is so pressing that it must be fixed before dropping 2.3? Otherwise I don't think we can get here anywhere.

Honestly, it's quite tiring because you can figure this out on your own by just going into https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Aupdated-desc and type "Nix 2.3", obvious results will appear.

We spent the last years explaining and answering to this over and over, this is disrespectful of the time of others.

What has been said for the last years was: "If you don't want Nix 2.3 to be removed, get zstd support", this is now done.

If you have objective and valid reasons to remove Nix 2.3, I am interested, for the time being, I do not see them, therefore, there's no reason to drop support for Nix 2.3 at the moment.

The project is frustrating enough for a lot of folks which were disrespected and burned out in the past, let's not make them ragequit just for the sake of increasing a version number with no benefits.
Please be kind and take into account the history of other people involved in this project.

If you want Nix 2.3 to move, please, let's collect all reasonable Nix 2.3 regressions, show they are fixed in a Nix release that is supported by nixpkgs and we can potentially move the needle **there**. In the meantime, thanks to @edef1c efforts, Nix 2.3 community did the work to unblock people wanting zstd support. This cannot work only in one way.
