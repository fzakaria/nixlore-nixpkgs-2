From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymusic-dl: init at 3.0.1
Date: Sun, 09 Jan 2022 15:47:36 +0000
Message-ID: <153564.c1008322405@nixpkgs.nixlore.dev>
In-Reply-To: <153564@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564#issuecomment-1008322405
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The interface seems to be in Chinese. Personally I don't see an issue in adding tools which are localized but this a limitation.
> ...
> [Localization](https://github.com/0xHJK/music-dl/tree/master/locale) seems to be present in the upstream repo.

I don't mind closing this PR if UI language is an issue.

> After looking at the source my point of view is that this is a tool not a Python module. Thus should not be in `development/python-modules` but in `tools`/application` (see also previous comment).

Sorry. I didn't notice your previous comment. I have moved this package to `tools/audio` section.
