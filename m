From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Mon, 24 Jul 2023 06:59:22 +0000
Message-ID: <239450.c1647325155@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1647325155
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of comments:

1. openmw will look for its data files in a fixed, known path. If `fallout-ce` doesn't do that, I suggest creating an unwrapped version that used as input for a wrapper that also takes the assets.
2. fallout-ce and fallout2-ce should absolutely be combined. `callPackages` is your friend here. Take a look at `mpd` as an example showing how to do that.
