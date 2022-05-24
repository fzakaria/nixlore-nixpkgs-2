From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 24 May 2022 09:58:36 +0000
Message-ID: <120479.c1135691724@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135691724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`manimlib` can be removed and either a `throw` or an actual alias added to `python-aliases.nix`. Preferably the former if the difference in API is big.
