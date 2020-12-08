From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Tue, 08 Dec 2020 19:34:32 +0000
Message-ID: <105674.c740909994@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-740909994
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey sorry, I spaced out on this a little. I've been working on a from source package, I just pushed what I have so far. 

There are two issues remaining:

1. as mentioned by @adisbladis, the usage of unstable features in the proxy. I was able to hack around this by using `RUSTC_BOOTSTRAP`, but I'm not sure if that's considered acceptable or not....
2. Some of the tests are failing in the proxy package, I still wasn't able to figure out what's going on there. If I skip the tests everything seems to work fine (I was even able to submit a contribution using the resulting binary...).

oh, and I also bumped the package to the just released `v0.1.5`
