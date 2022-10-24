From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli2: 2.7.33 -> 2.8.5
Date: Mon, 24 Oct 2022 22:05:21 +0000
Message-ID: <197270.c1289679458@nixpkgs.nixlore.dev>
In-Reply-To: <197270@nixpkgs.nixlore.dev>
References: <197270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197270#issuecomment-1289679458
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the integration, backend and functional tests (were very slow >= 10 min).

I only kept the unit tests execution to ensure that the program "is mostly tested" without degrading the build time (~2 min)

What do you think?
