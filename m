From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Mar 2021 00:47:47 +0000
Message-ID: <112477.c797154531@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-797154531
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the RELEASE_TMP wrapper anyways. If we need to provide another env var (RELEASE_COOKIE) that cannot be wrapped, we might as well get rid of it completely.
removed the .bat file
(I've confirmed that the bat file gets added on a build that is non windows)
