From: "perlinm" <perlinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 08:07:13 +0000
Message-ID: <211117.c1386642095@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1386642095
X-GitHub-Login: perlinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting the `~/.Mathematica` and starting fresh causes Mathematica to behave as if I freshly installed it.  I get a prompt to activate Mathematica, after which it behaves exactly as described above.  In fact, that is how I discovered my hack with `init-13.2.0.0.m`: I first deleted `~/.Mathematica`, and then tried deleting directories **within** `~/.Mathematica` one by one to test differences in behavior.
