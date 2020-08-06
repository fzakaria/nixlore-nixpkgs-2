From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fritzing: Use wrapQtAppsHook
Date: Thu, 06 Aug 2020 21:24:12 +0000
Message-ID: <89117.c670199408@nixpkgs.nixlore.dev>
In-Reply-To: <89117@nixpkgs.nixlore.dev>
References: <89117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89117#issuecomment-670199408
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an incremental improvement to me, using Qt's `mkDerivation` is already better than the stdenv one, and `fritzing` already does not build (at least here).

So I'm landing this.

@josephtheengineer @Mic92 If you have found the changes required to make this pass the finish line and actually build, maybe you could open a PR that makes fritzing actually build? (or @reardencode, you could maybe do it based on their feedback, if you want to use it someone will have to after all :))
