From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-metadata: init at 1.5.0
Date: Thu, 06 Jan 2022 22:21:34 +0000
Message-ID: <153767.c1006977860@nixpkgs.nixlore.dev>
In-Reply-To: <153767@nixpkgs.nixlore.dev>
References: <153767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153767#issuecomment-1006977860
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, for some reason nixpkgs-review fails to build the packages, but if I manually nix-build them it works. 

Apparently the alias `googleapis_common_protos` behaved kind of strange, switching to `googleapis-common-protos` allows the checks to pass on Darwin + seems to fix `nixpkgs-review` build problem (at least it succeeds now for me locally). Please try again?
