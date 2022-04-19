From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Tue, 19 Apr 2022 09:24:45 +0000
Message-ID: <169183.c1102376139@nixpkgs.nixlore.dev>
In-Reply-To: <169183@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#issuecomment-1102376139
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As (probably?) the main author of wp4nix, I have a simple question: why would you want this in nixpkgs?

At first I just used fetchzip with the official zip archives. Then you (https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-702753498) told me that they republish zips so this would've caused problems. I could've probably used fetchSvn or however it's called but it seemed like wp4nix was a better solution as it made it easier to autoupdate.

I'm now using this in https://github.com/NixOS/nixpkgs/pull/135966 to fetch the official themes/extensions so you can update them independently of the wordpress distribution.

So we're not actually telling anyone to run it to fetch the full set of themes and extensions.
