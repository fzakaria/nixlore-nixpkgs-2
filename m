From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 6.2.0 -> 7.1.1
Date: Mon, 21 Feb 2022 21:07:25 +0000
Message-ID: <161145.c1047228779@nixpkgs.nixlore.dev>
In-Reply-To: <161145@nixpkgs.nixlore.dev>
References: <161145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161145#issuecomment-1047228779
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs but the version information says 
> Electron 17.0.1 and Chromium 98.0.4758.82

which is the spec of v7.1.2 (just released).

Not sure how that is possible, but this probably needs an update of `package.json` and `yarn.{lock,nix}`
