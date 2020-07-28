From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 28 Jul 2020 17:25:24 +0000
Message-ID: <94055.c665171191@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-665171191
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. packages under like gnome3. or pantheon. attributes don't show up in search results (so you can't install them)

Yeah the recurseForDerivations feature is missing. It's easy to add though since `nix search` supports it as well.

> 2. removing packages seems broken?

I had install / remove working, but there may be an issue if the thing installed is a different path than what's in nixpkgs. I'll take a look.
