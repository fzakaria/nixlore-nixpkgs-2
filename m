From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Sat, 30 May 2020 13:58:21 +0000
Message-ID: <89136.c636334730@nixpkgs.nixlore.dev>
In-Reply-To: <89136@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#issuecomment-636334730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I documented this lovelaceModules stuff in the wiki: https://nixos.wiki/wiki/Home-assistant

Thanks, though slight hickup. The internal webservers serving the `www` directory does not follow symlinks. See https://github.com/home-assistant/core/blob/dev/homeassistant/components/http/static.py#L28-L29. I haven't dug too deep yet on how to overwrite this, but if that's not exposed we might want to patch that.



> Thanks. I still see value in having a common abstraction that makes it easy to add custom cards though!

So do I, just not in this pull request. Same goes for themes.
