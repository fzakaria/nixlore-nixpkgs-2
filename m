From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: use ffmpeg instead of ffmpeg_3
Date: Mon, 26 Apr 2021 18:14:19 +0000
Message-ID: <120657.c827045985@nixpkgs.nixlore.dev>
In-Reply-To: <120657@nixpkgs.nixlore.dev>
References: <120657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120657#issuecomment-827045985
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get

> WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded

> when playing a song. But that also happens on master.

A phonon backend needs to be manually installed if you're not on kde. See #103543.
