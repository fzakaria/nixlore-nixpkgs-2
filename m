From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 21:39:18 +0000
Message-ID: <95831.c1000534335@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000534335
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit: this pid file isn't being created (or is very short-lived), so something else is wrong.

Process wasn't forking, fixed the systemd service.

> Also, at the risk of bikeshedding, for consistency with other distributions we should probably rename the service from rstudio to rstudio-server.

Done.

I've added a crude test, it would be good to improve it if somebody knows how to do a more meaningful check from curl.
