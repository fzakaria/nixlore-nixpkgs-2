From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 1.2.0.2583 -> 1.2.2.2699
Date: Mon, 20 Feb 2023 22:45:23 +0000
Message-ID: <217306.c1437641390@nixpkgs.nixlore.dev>
In-Reply-To: <217306@nixpkgs.nixlore.dev>
References: <217306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217306#issuecomment-1437641390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like all `Pre-release` use `.devlop` and releases use `.master`. So an if case might be needed for `Pre-release` and regular releases.

The update script uses the releases api endpoint instead of the one for tags now. In my experience it doesn't expose pre-releases.
