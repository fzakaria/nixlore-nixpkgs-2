From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: 1.7b1 -> 1.7.0
Date: Sat, 26 Dec 2020 11:23:35 +0000
Message-ID: <107605.c751346319@nixpkgs.nixlore.dev>
In-Reply-To: <107605@nixpkgs.nixlore.dev>
References: <107605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107605#issuecomment-751346319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1.7.0 (2020-12-25)

It's has been a beta since a long time, let's make it official :)

Sonata now requires [python-mpd](https://github.com/Mic92/python-mpd2) >= 2.0.

New features

* Rewind to the begin of track when pressing the "Previous" button, if the song
  has been read for more than 5 seconds (@supergln)
  https://github.com/multani/sonata/pull/102
* add "Shuffle by album"
  https://github.com/multani/sonata/pull/59
* repeat single song (Corentin Néau)
  https://github.com/multani/sonata/pull/95


Bug Fixes

* fix refreshing profiles upon connections add/delete (Corentin Néau)
  https://github.com/multani/sonata/pull/92
* fix update of cover and text in fullscreen mode (Corentin Néau)
  https://github.com/multani/sonata/pull/93
* removed Gtk CSS warnings (Benjamin Debeerst)
  https://github.com/multani/sonata/pull/97
* mpd does not report volume when state is stopped
  https://github.com/multani/sonata/pull/105
* Compatibility fix with newer Python, GObject, python-mpd (Simon McVittie)
  https://github.com/multani/sonata/pull/107
  https://github.com/multani/sonata/pull/108
  https://github.com/multani/sonata/pull/109
  https://github.com/multani/sonata/pull/110
  https://github.com/multani/sonata/pull/112
* Add keywords to the .desktop file (Javi Merino)
  https://github.com/multani/sonata/pull/111
* Improve downloading lyrics from LyricsWiki
  https://github.com/multani/sonata/pull/115
  ```
