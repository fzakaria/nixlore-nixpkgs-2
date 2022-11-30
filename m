From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 04:40:02 +0000
Message-ID: <201951.c1331635511@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1331635511
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't speak for Hindi (I picked it at random) but as far as Chinese goes that's completely untrue... a quick glance at Weibo (which is comparably popular to Twitter) or similar will show huge amounts of Chinese-only content. In fact many large English sites are blocked outright. I'm somewhat skeptical of those Wikipedia figures; they're sourced from W3Techs who don't publish enough about their methodology for me to really pick at it but what they do say seems like it could potentially introduce systemic bias. But anyway I don't see why the package naming should necessarily be based on the frequency of the languages on the web, especially based on one Western source that primarily specializes in measuring server technology.

The names don't really matter much though; I mostly just think that we should not ship a worse multilingual experience out of the box than e.g. Fedora, Ubuntu, macOS or Windows, and any UI issues should be addressed as UI issues. Merging the fonts into a single UI entry seems fine as long as it doesn't break websites and applications that request the language-specific names (perhaps those could be included as separate but hidden entries, if that's necessary and viable), and offering a slimmed down package is a good idea for people who want or need it, but I don't think gutting language support out of the box is a good approach.
