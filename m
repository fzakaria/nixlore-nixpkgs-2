From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Fri, 22 Jan 2021 15:02:40 +0000
Message-ID: <109647.c765465196@nixpkgs.nixlore.dev>
In-Reply-To: <109647@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#issuecomment-765465196
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. What's happening is it overrides the sway-unwrapped attribute [here](https://github.com/colemickens/nixpkgs-wayland/blob/master/flake.nix#L45), but doesn't override the wrapper. Since the wrapper no longer puts swaybg in its `$PATH`, the nixpkgs-wayland version cannot find it.
