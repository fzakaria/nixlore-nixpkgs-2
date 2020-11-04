From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add auto-updater script
Date: Wed, 04 Nov 2020 17:53:42 +0000
Message-ID: <102694.c721882191@nixpkgs.nixlore.dev>
In-Reply-To: <102694@nixpkgs.nixlore.dev>
References: <102694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102694#issuecomment-721882191
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samuela what is the advantage of this approach versus using @r-ryantm?

They're more or less the same, with the main difference being that nixpkgs-upkeep does packages that @r-ryantm is not auto-updating. A few other differences: nixpkgs-upkeep has build logs available for all to see on GitHub Actions, only is based on the auto-update scripts that are already in nixpkgs for convenience, and runs every 12 hours.

It's not really meant to be a competition though. I mainly created this PR so that slack could have all of the update.sh conveniences that other packages like vscode and spotify have.
