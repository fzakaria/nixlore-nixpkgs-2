From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: top-level: {} -> { }
Date: Wed, 10 Mar 2021 23:49:59 +0000
Message-ID: <115373.c796297605@nixpkgs.nixlore.dev>
In-Reply-To: <115373@nixpkgs.nixlore.dev>
References: <115373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115373#issuecomment-796297605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please undo the space changes. They don't add any value and are only an obstacle when using git blame.

You can always specify ignore-rev https://git-scm.com/docs/git-blame#Documentation/git-blame.txt---ignore-revltrevgt or we start an ignore rev file. I think the disadvantages really out weight telling new commits over and over to not use {}.
