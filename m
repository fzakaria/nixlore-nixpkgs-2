From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 11:07:37 +0000
Message-ID: <120761.rc621104706@nixpkgs.nixlore.dev>
In-Reply-To: <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621104706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ++ optional ipythonSupport python3.pkgs.ipython
> +  ++ optional lastfmSupport python3.pkgs.pylast
> +  ++ optional (lyricsManiaSupport || lyricsWikiSupport) python3.pkgs.lxml
> +  ++ optional lyricsWikiSupport python3.pkgs.beautifulsoup4
> +  ++ optional multimediaKeySupport keybinder3
> +  ++ optional musicBrainzSupport python3.pkgs.musicbrainzngs
> +  ++ optional podcastSupport python3.pkgs.feedparser
> +  ++ optional wikipediaSupport webkitgtk;

```suggestion
  ]) ++ lib.optional deviceDetectionSupport udisks
  ++ lib.optional notificationSupport libnotify
  ++ lib.optional scalableIconSupport gnome3.librsvg
  ++ lib.optional bpmCounterSupport gst_all_1.gst-plugins-bad
  ++ lib.optional ipythonSupport python3.pkgs.ipython
  ++ lib.optional lastfmSupport python3.pkgs.pylast
  ++ lib.optional (lyricsManiaSupport || lyricsWikiSupport) python3.pkgs.lxml
  ++ lib.optional lyricsWikiSupport python3.pkgs.beautifulsoup4
  ++ lib.optional multimediaKeySupport keybinder3
  ++ lib.optional musicBrainzSupport python3.pkgs.musicbrainzngs
  ++ lib.optional podcastSupport python3.pkgs.feedparser
  ++ lib.optional wikipediaSupport webkitgtk;
```
