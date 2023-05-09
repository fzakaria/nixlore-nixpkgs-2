From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Tue, 09 May 2023 04:40:51 +0000
Message-ID: <230375.c1539396183@nixpkgs.nixlore.dev>
In-Reply-To: <230375@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#issuecomment-1539396183
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/unityhub/default.nix#L25 looks like it's at least the second time XDG_DATA_DIRS in buildfhsenv has been noticed. That change was part of #204005 though XDG_DATA_DIRS is not directly referenced. I don't think that needs to be updated in this PR.

I actually copied the fix from https://github.com/NixOS/nixpkgs/pull/173811, see [this comment](https://github.com/NixOS/nixpkgs/pull/173811#discussion_r1073080970), perhaps I should've pushed harder to the get root issue fixed...

I think updating the unityhub package to remove the workaround would be fine in this PR, or I can make a separate PR to remove it, whichever works better.
