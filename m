From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzwave: use official version
Date: Sat, 03 Apr 2021 19:52:51 +0000
Message-ID: <118391.c812917419@nixpkgs.nixlore.dev>
In-Reply-To: <118391@nixpkgs.nixlore.dev>
References: <118391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118391#issuecomment-812917419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that `home-assistant` now depends on both versions of `openzwave`. Any idea why?

Turns out this is solved by switching the order of `override` and `overridePythonAttrs`.
