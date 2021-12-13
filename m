From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Mon, 13 Dec 2021 04:06:41 +0000
Message-ID: <150285.c992090197@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-992090197
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The multimc debranding is a breaking change. Save files are now located at `~/.local/share/DevLauncher` and the config file is now called `devlauncher.conf` instead of `multimc.conf`, breaking existing installations unless manual steps are taken to migrate the save files. I think this kind of change is _acceptable_ for the unstable branch but I will create a release note entry before publishing this PR.
