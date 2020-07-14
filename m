From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: allow hosting with apache httpd webserver
Date: Tue, 14 Jul 2020 11:23:57 +0000
Message-ID: <93070.c658125516@nixpkgs.nixlore.dev>
In-Reply-To: <93070@nixpkgs.nixlore.dev>
References: <93070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93070#issuecomment-658125516
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 the problem is that you're one of a very few number of people who use `httpd` on NixOS. So who would
- write the code to support `nextcloud/httpd` on NixOS?
- maintain the code to support `nextcloud/httpd` on NixOS?
- ensure adding support for another website doesn't complicate the existing module for `nginx` users?

As @schneefux mentioned there has been discussion on abstracting web services out, but in years it hasn't moved anywhere. Unless a nice abstraction could be applied then it just isn't justified to complicate the `nextcloud` module (which is used and developed by many people with `nginx`) so a very small number of people (1?) can utilize the module with `httpd`.

As a fellow `httpd` user I sympathize. I would love to see this, but haven't been able to justify the energy involved in working through an abstracted web service module that is really good, especially given how easy it is to manually install `nextcloud`. If you decide to work on an abstracted web service module ping me as I'd be interested at least to look it over.

I propose we close this as I don't believe there is anything actionable here that anyone is willing to take on. Sorry I don't have a better answer @dasj19 :disappointed:
