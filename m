From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell-modules: Fixes build for beam-* and postgresql-simple-migration
Date: Sun, 04 Apr 2021 01:49:25 +0000
Message-ID: <118434.c812955451@nixpkgs.nixlore.dev>
In-Reply-To: <118434@nixpkgs.nixlore.dev>
References: <118434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118434#issuecomment-812955451
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems is no longer necessary to report this upstream, [they have already loosen version bounds on aeson](https://github.com/haskell-beam/beam/commit/d73cc50ca41b44b40d086356298fa5150fd040c1) it should be available in the next beam's release.

Let me know if we should still attach a _"Needed till next beam's release"_ note though.
