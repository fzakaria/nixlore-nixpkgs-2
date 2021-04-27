From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 17:30:44 +0000
Message-ID: <120761.rc621440182@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621105073@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621105073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621440182
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ++ optional multimediaKeySupport keybinder3
> +  ++ optional musicBrainzSupport python3.pkgs.musicbrainzngs
> +  ++ optional podcastSupport python3.pkgs.feedparser
> +  ++ optional wikipediaSupport webkitgtk;
> +
> +  checkInputs = with python3.pkgs; [
> +    mox3
> +    pytest

Alternatively, I pushed a change which patches the Makefile's test method rather than duplicating it. Perhaps you'll find that more acceptable.
