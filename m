From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Thu, 12 Nov 2020 10:01:14 +0000
Message-ID: <103156.c725975012@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-725975012
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what if we had both options available to the users? Can we have this package as well, perhaps under `tor-browser-bundle-bin-mutable` name?

I imagine there might be some people who would like to have a mutable Tor Browser installation (i.e. as close to the original Tor Browser). One use case is being able to update immediately via Tor Browser itself.
