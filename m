From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.asyncwhois: 1.0.1 -> 1.0.2
Date: Mon, 20 Feb 2023 23:17:32 +0000
Message-ID: <217384.c1437661859@nixpkgs.nixlore.dev>
In-Reply-To: <217384@nixpkgs.nixlore.dev>
References: <217384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217384#issuecomment-1437661859
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get it to build on Python 3.11 we need a new `whodap` release as `whodap-0.1.7` uses `asynctest`. 

https://github.com/pogzyb/whodap/issues/25
