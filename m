From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Crashes when displayManager.autoLogin is set
Date: Thu, 17 Sep 2020 15:12:36 +0000
Message-ID: <97795.c694303324@nixpkgs.nixlore.dev>
In-Reply-To: <97795@nixpkgs.nixlore.dev>
References: <97795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97795#issuecomment-694303324
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's possible that it only needs one of `wants` or `after`

I doubt this part: `wants` and `after` are independent, and we need the display manager to wait until the other services are started, so we probably do need both. I'm not sure about the second part, I need to investigate.
