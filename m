From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.1.0 -> 1.2.0
Date: Wed, 18 Nov 2020 03:46:12 +0000
Message-ID: <104117.c729383787@nixpkgs.nixlore.dev>
In-Reply-To: <104117@nixpkgs.nixlore.dev>
References: <104117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104117#issuecomment-729383787
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, apparently debugpy was broken just yesterday because a change in one of the dependencies: https://hydra.nixos.org/eval/1627728?filter=debugpy&compare=1627648&full=#tabs-still-fail

So it's not caused by the upgrade. I've created an issue here: #104125
