From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot 4 RC 1 Isn't Openning At All
Date: Thu, 23 Feb 2023 14:51:44 +0000
Message-ID: <216940.c1441923917@nixpkgs.nixlore.dev>
In-Reply-To: <216940@nixpkgs.nixlore.dev>
References: <216940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216940#issuecomment-1441923917
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in master yet, only in staging(-next) since a ton of packages depend on that one and have to be rebuilt. Staging-next gets merged into master once it passes enough tests, see #216499 . From master things then get merged into the release channels after passing the release channgels' respective tests.

22.11 seems to have an older libX11 so it should not be affected by this issue. No idea if it will get bumped.
