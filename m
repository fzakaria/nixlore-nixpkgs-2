From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Mon, 28 Nov 2022 09:15:02 +0000
Message-ID: <202698.r1195442727@nixpkgs.nixlore.dev>
In-Reply-To: <202698@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#pullrequestreview-1195442727
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest renaming the man pages first (`mv docs/{,honk-}intro.1`) and then installing them with `installManPage`.
