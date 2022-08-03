From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 2.2.0 -> 2.3.0
Date: Wed, 03 Aug 2022 21:00:51 +0000
Message-ID: <184895.r1061005230@nixpkgs.nixlore.dev>
In-Reply-To: <184895@nixpkgs.nixlore.dev>
References: <184895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184895#pullrequestreview-1061005230
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would also add the udev rule https://github.com/todbot/blink1/blob/master/linux/51-blink1.rules, so I can reference it in `services.udev.packages`.

Reviewed-by: hax404 <hax404@users.noreply.github.com>
