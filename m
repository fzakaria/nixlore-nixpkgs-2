From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.costestimate: 3.3.0 -> 3.4.0
Date: Tue, 21 Dec 2021 14:46:20 +0000
Message-ID: <150662.c998837477@nixpkgs.nixlore.dev>
In-Reply-To: <150662@nixpkgs.nixlore.dev>
References: <150662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150662#issuecomment-998837477
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it around 5. of december, when the package `celery` was not broken.

Testing can be done by setting: `services.octoprint.plugins = plugins: with plugins; [ costestimation ];`
