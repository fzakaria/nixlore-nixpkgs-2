From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriametrics: 1.89.1 -> 1.91.0
Date: Tue, 23 May 2023 17:21:56 +0000
Message-ID: <228961.c1559858239@nixpkgs.nixlore.dev>
In-Reply-To: <228961@nixpkgs.nixlore.dev>
References: <228961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228961#issuecomment-1559858239
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@denisgolius these failing tests are blocking our update of VictoriaMetrics in nixpkgs, in case you know anything about them:
- https://logs.ofborg.org/?key=nixos/nixpkgs.228961&attempt_id=9f83e387-8502-4b61-9e3e-9c04993f979d
- https://logs.ofborg.org/?key=nixos/nixpkgs.228961&attempt_id=d28bf142-64eb-40d5-8806-b301c055cb19

(When I apply this PR on top of `master` and build on my 7950X3D, I don't see any test failures, so I don't know whether it's CPU differences on ofborg, of just ofborg being more loaded.)
