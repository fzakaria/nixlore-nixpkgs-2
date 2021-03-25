From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Thu, 25 Mar 2021 17:06:58 +0000
Message-ID: <117451.c807109811@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-807109811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 thanks, interestingly no log?

The blas failure is above and rustc somehow died in genereating man pages. I think I have built it before with 10 minute timeouts which worked. All other failures are somewhere intermediate and my logging is a bit broken so it could have failed fetching them.
