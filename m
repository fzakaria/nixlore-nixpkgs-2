From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Wed, 24 Jun 2020 20:48:43 +0000
Message-ID: <91417.c649063430@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-649063430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer I don't think disabling `uvloop` on 3.8 is a workable solution. Lots of stuff depends on it and 3.8 is now the default. We should either fix it or disable the tests completely.

The commit was from January, long before the (python3 -> python38) switch. And I did it so that I could review other packages, I agree it's not a great fix eitiher
