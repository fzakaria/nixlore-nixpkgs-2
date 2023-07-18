From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened: remove gcc10 override
Date: Tue, 18 Jul 2023 17:42:42 +0000
Message-ID: <243600.c1640679320@nixpkgs.nixlore.dev>
In-Reply-To: <243600@nixpkgs.nixlore.dev>
References: <243600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243600#issuecomment-1640679320
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... the problem I have here is that we disable some security features for the sake of being able to use a newer C compiler and I'm not sure if that's what we want (granted, some packages fail to build, but I'm not sure which option is preferable).

Hence I'd like to gather some opinions from the other kernel package maintainers here.
Also cc @ajs124 @dasJ. I hope I'm not mistaken, but weren't you using hardened kernels in your infrastructure? If yes, I'd be interested in your opinion as well %)
