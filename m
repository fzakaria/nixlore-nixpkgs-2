From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 01 Apr 2021 20:29:36 +0000
Message-ID: <116544.c812153945@nixpkgs.nixlore.dev>
In-Reply-To: <116544@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#issuecomment-812153945
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais I tried to override wlroots for wayfire and wcm, but I
> couldn't get it through the plugin system, any pointers?

I've just pushed a commit to this PR that should do this -- do with it
whatever you want. :)

BTW: in my experience usual convention is to call versioned attributes
e.g. wlroots_0_12, rather than wlroots-0-12.
