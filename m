From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 13:20:21 +0000
Message-ID: <246461.c1660303390@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660303390
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not suggesting we change the default value handling, but what about a warning/notice if it isn't set that says there may be periodic breakage when the package is updated?

Likewise, we could give a warning/notice when the current schema version doesn't match the one if it is set? I've noticed that other packages like `gitea` and `akkoma` both have warnings when variables/settings change.

In both cases, it would help with discovery the process or at least the first steps, which would give a better experience since it is difficult to keep up with every package and it's changes and it is a non-obvious (to me at least) solution.
