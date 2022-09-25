From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Sun, 25 Sep 2022 00:00:22 +0000
Message-ID: <192781.c1257086088@nixpkgs.nixlore.dev>
In-Reply-To: <192781@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#issuecomment-1257086088
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/192781/checks?check_run_id=8531991299

This second failure is the one I was getting until I added that native build input. I am not entirely sure what is going on because it seems like without it, Python tries to fetch from PyPI during the buildPhase, which is not allowed since it is sandboxed.
