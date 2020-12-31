From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: add openFirewall option
Date: Thu, 31 Dec 2020 12:58:00 +0000
Message-ID: <107969.r560344959@nixpkgs.nixlore.dev>
In-Reply-To: <107969@nixpkgs.nixlore.dev>
References: <107969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107969#pullrequestreview-560344959
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

At first I was a little mixed on this PR, since the port is not configurable through Nix, but then this PR made me aware of other ports used by Jellyfin (I was happily using it with just 8096 open), so now I think this PR is useful even if just for discovery purposes. So I think documenting that will prevent some misconceptions.
