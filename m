From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior-tui: 0.10.4 -> 0.13.12
Date: Mon, 19 Apr 2021 08:58:45 +0000
Message-ID: <119806.c822299933@nixpkgs.nixlore.dev>
In-Reply-To: <119806@nixpkgs.nixlore.dev>
References: <119806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119806#issuecomment-822299933
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it crash like when starting without a config on a headless system?

Maybe the problem is that there is no TaskWarrior in the dependencies. It wasn't available in previous releases, so I decided not to add it.
