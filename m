From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeline: fix build, migrate to wxPython_4_2
Date: Sun, 19 Mar 2023 08:24:29 +0000
Message-ID: <221908.c1475149243@nixpkgs.nixlore.dev>
In-Reply-To: <221908@nixpkgs.nixlore.dev>
References: <221908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221908#issuecomment-1475149243
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there are a lot of Python errors under `nixpkgs-review` that are not reproducible outside, for example, polluting the environment of `timeline`, which uses `python310Packages.humblewx`, with `python311Packages.humblewx`.

https://user-images.githubusercontent.com/9713184/226162826-c3ca786a-0763-4731-95c6-1fb842467dde.png

I think it works if you run a `nix-build` manually.
