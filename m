From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: 1.2.7 -> 1.3.1
Date: Sat, 29 Oct 2022 13:59:53 +0000
Message-ID: <197234.c1295844967@nixpkgs.nixlore.dev>
In-Reply-To: <197234@nixpkgs.nixlore.dev>
References: <197234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197234#issuecomment-1295844967
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 ~It doesn't work for me for some reason. I am having segfault on launch.~
> 
> [edit] Never mind. It was because of #177720

`rm -rf ls ~/.cache/corectrl/qmlcache/` fixed it for me.

Unfortunately this seems to remove existing profiles / settings.

**EDIT:** Exported the profile this time to prevent future data loss.
