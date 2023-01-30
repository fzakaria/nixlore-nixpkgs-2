From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] imagemagick6: mark insecure
Date: Mon, 30 Jan 2023 17:05:54 +0000
Message-ID: <213597.c1408993570@nixpkgs.nixlore.dev>
In-Reply-To: <213597@nixpkgs.nixlore.dev>
References: <213597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213597#issuecomment-1408993570
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I dislike about backporting this, is that this might break people's setups on the stable channel, without the package maintainers of derivations dependent on imagemagick6 having any time to react.

But I guess this is our normal process?
