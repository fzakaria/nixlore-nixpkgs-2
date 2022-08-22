From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewall: add warning when firewall used with docker
Date: Mon, 22 Aug 2022 19:38:43 +0000
Message-ID: <187637.c1222834155@nixpkgs.nixlore.dev>
In-Reply-To: <187637@nixpkgs.nixlore.dev>
References: <187637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187637#issuecomment-1222834155
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not going this route https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-786543067 ?

I agree that fixing the root cause would be preferable. That said, the linked solution was proposed about 1.5 years ago and no progress has been made. I don't know the specifics, but I'm guessing there are some implementation complications that would require special consideration. Given the severity of this behavior, I think it would be prudent to merge this in the meantime and backport it into `22.05`, if possible.
