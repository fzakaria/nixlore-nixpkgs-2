From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Tue, 28 Jun 2022 05:41:22 +0000
Message-ID: <179375.c1168250056@nixpkgs.nixlore.dev>
In-Reply-To: <179375@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#issuecomment-1168250056
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd have one question regarding this PR. In the near future I plan on adding https://github.com/liip/taxi-zebra as well to nixpkgs. taxi-zebra is a backend for taxi.

taxi-zebra has a dependency on taxi as it uses its API. when installing taxi-zebra, they both need to be on the same path as oterwise taxi won't see the zebra backend when using the CLI.

What would be the best way to go about adding this? Should I for example just in the prePatch add optionally taxi-zebra to taxi dependencies?
