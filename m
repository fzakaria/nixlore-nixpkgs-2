From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 11:53:56 +0000
Message-ID: <133482.c896762215@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896762215
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seriously wondering if that's worth the effort: when we disable the tests entirely to work around a linker issue, it seems to me as if the build may pass, but the package won't work properly.
Also, Hydra is supposed to be run on NixOS (IIRC it won't be easy to get it to run on other Linux distros or even Darwin).
