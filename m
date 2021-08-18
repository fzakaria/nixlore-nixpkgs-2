From: "gmfawcett" <gmfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 14:26:27 +0000
Message-ID: <134605.rc691291773@nixpkgs.nixlore.dev>
In-Reply-To: <134605.rc691146574@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.rc691146574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r691291773
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
> @@ -0,0 +1,7 @@
> +--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
> ++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
> +@@ -88,1 +88,3 @@
> +-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";

I take your point... but I've used Candle on several machines (Windows, and various Debian derivatives), and never had to _think_ about where the settings file was, the software just worked as expected. I have to assume they are patching it downstream.

An upstream fix seems unlikely -- the [git repo](https://github.com/Denvi/Candle/) has 285 open issues, and 18 open pull requests dating back a few years.  It's handy software for people driving CNC's, it's a shame that it isn't getting more attention.
