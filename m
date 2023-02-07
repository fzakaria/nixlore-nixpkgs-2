From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nushell0_75: init at 0.75.0
Date: Tue, 07 Feb 2023 04:02:58 +0000
Message-ID: <214904.c1420166667@nixpkgs.nixlore.dev>
In-Reply-To: <214904@nixpkgs.nixlore.dev>
References: <214904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214904#issuecomment-1420166667
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state does seem less than ideal, but I don't personally think a backport of a specific version is a proper solution. The stable release by design is a point in time snapshot of versions. Unfortunately, nushell has a fast release cadence, while still introducing breaking changes during that cadence. 

I would not expect such a package to receive a backport, and I don't think it appropriate to add an arbitrary version package for it. What happens when 0.76.0 is released in a week? And then the week after that?

Unstable already has 0.74.0 and will soon have 0.75.0. You can consume nushell from unstable if you want a build cache, and keep the rest of your system on 22.11 if desired.
