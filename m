From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 16:56:41 +0000
Message-ID: <103680.c726875811@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-726875811
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No but I made an odd observation.

I wanted to check if 3.0.2 also crashes so I reverted https://github.com/NixOS/nixpkgs/commit/ea161a63070ee425a1937a2d49d2557ca0f88d4f in my nixpkgs. As I expected version 3.0.2 did not crash.

So "un-reverted" the above commita and went back to 3.0.3. And to my suprise it is working now too.

What I don't know know is if the problem was that I went from an older version (3.0.0 or 3.0.1, unfortunatly I ran garbage collect so I don't know) directly to 3.0.3 and there was some incompatiblity in the config that was fixed by having 3.0.2 in between?
