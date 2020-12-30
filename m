From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix installPhase bug skipping hooks
Date: Wed, 30 Dec 2020 15:10:02 +0000
Message-ID: <107967.c752654952@nixpkgs.nixlore.dev>
In-Reply-To: <107967@nixpkgs.nixlore.dev>
References: <107967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107967#issuecomment-752654952
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really the place to solve this? Is it necessary to solve this on each and every package for which a pre/post install hook might be desirable? Or does the bug only happen with tbb?
