From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2orgpy: init at 0.4.0
Date: Wed, 07 Jun 2023 15:40:31 +0000
Message-ID: <203015.r1468026527@nixpkgs.nixlore.dev>
In-Reply-To: <203015@nixpkgs.nixlore.dev>
References: <203015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203015#pullrequestreview-1468026527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Now that you use all-packages.nix, I think the expression should be moved away from the python-modules directory. Move it to tools/misc directory or something like that.

Also, the commit message should be:

ical2orgpy: init at ...
