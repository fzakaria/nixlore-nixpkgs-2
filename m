From: "jkwill87" <jkwill87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mnamer package broken
Date: Wed, 15 Sep 2021 17:00:41 +0000
Message-ID: <137188.c920202201@nixpkgs.nixlore.dev>
In-Reply-To: <137188@nixpkgs.nixlore.dev>
References: <137188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137188#issuecomment-920202201
X-GitHub-Login: jkwill87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in [v2.5.4](https://pypi.org/project/mnamer/2.5.4/). Thanks for raising the issue!

@urlordjames I'm not familiar with Nix myself but I imagine we just need to [bump the version number and sha256 hash](https://github.com/NixOS/nixpkgs/blob/254847bceaa6ebfcc123b5abbfeb1e49e9e4c5ba/pkgs/applications/misc/mnamer/default.nix#L5)? Also, thanks for maintaining the package 😄.
