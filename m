From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Wed, 29 Dec 2021 08:54:06 +0000
Message-ID: <152331.c1002466915@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1002466915
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda that would be great.  I'm currently doing that using `toPythonModule` and adding it in to `packageOverrides` for the home-assistant app derivation.

Not sure what the cleanest way to do this from within the derivation is - it'd be a shame to have to factor out the whole thing into a variable, perhaps there's a good way to get at a `self` from within it?
