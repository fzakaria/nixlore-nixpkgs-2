From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Mon, 27 Dec 2021 19:48:19 +0000
Message-ID: <152331.r840539393@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#pullrequestreview-840539393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't expose Home Assistant inside `pythonPackages` because of the overrides. Use `toPythonModule` if you need it anyway.
