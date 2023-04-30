From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limit autorandr udev rule spamming
Date: Sun, 30 Apr 2023 16:12:32 +0000
Message-ID: <219535.c1529064350@nixpkgs.nixlore.dev>
In-Reply-To: <219535@nixpkgs.nixlore.dev>
References: <219535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219535#issuecomment-1529064350
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I may have notified the wrong maintainers, I am making a new attempt with the people displayed on the nixos.org search page:
@globin 
@coroa 

Looking at the latest commit, it also seems that @r-ryantm is ensuring that this derivation keeps the pace up with the `autorandr` project.

Sorry if this feels like spamming but if any of you have an idea about the right way to fix this issue, I'd be happy to provide some effort on a PR (please take into account that I am not fluent in nix, I feel like I have a pretty basic understanding of how it works).

I did not yet found a satisfying workaround, using the `autorandr` hook scripts was kind of hacky and britttle.
