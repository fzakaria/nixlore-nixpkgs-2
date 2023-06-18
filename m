From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.survey: 3.4.3 -> 4.4.0
Date: Sun, 18 Jun 2023 21:05:51 +0000
Message-ID: <238427.r1485195797@nixpkgs.nixlore.dev>
In-Reply-To: <238427@nixpkgs.nixlore.dev>
References: <238427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238427#pullrequestreview-1485195797
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4.x versions of `survey` are not yet accepted by the only package in nixpkgs that uses it (`maestral`), so I would prefer to hold this back until https://github.com/samschott/maestral/pull/927 or similar is accepted and released upstream.
