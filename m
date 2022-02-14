From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Mon, 14 Feb 2022 13:53:30 +0000
Message-ID: <158245.c1039113247@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1039113247
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu now that [the fix has been merged](https://nixpk.gs/pr-tracker.html?pr=157631), I updated my flake, and indeed adding `alsa-utils` to my config solves the problem, and the volume widget works.
