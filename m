From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiopegelonline: init at 0.0.6
Date: Fri, 15 Sep 2023 22:09:00 +0000
Message-ID: <250625.c1721921523@nixpkgs.nixlore.dev>
In-Reply-To: <250625@nixpkgs.nixlore.dev>
References: <250625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250625#issuecomment-1721921523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please swap the order of the two commits, the current order will cause an eval error when landing in between them, e.g. while bisecting this tree.
