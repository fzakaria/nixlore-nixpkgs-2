From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Mon, 02 Oct 2023 22:32:00 +0000
Message-ID: <258462.c1743861669@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1743861669
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

infinisil comment points to a 1 release requirement for throw removal.

From the release wiki the removal of throws was 1 release as well:

> - Remove old aliases that have been `throw`s for at least one release.

From https://github.com/NixOS/release-wiki/pull/60/commits/392ae703c8f83ec917999cc1b895f880d7e7c352

To recap, this PR removes throws that have been in aliases for over 10 months (at least 1 release) and doesn't convert any working alias to a throw.

I believe this is in line with current deprecation expectations and won't cause (new) downstream breakage.
