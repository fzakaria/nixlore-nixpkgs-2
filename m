From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: 0.32.0 -> 0.32.1
Date: Mon, 06 Feb 2023 16:46:14 +0000
Message-ID: <214959.r1285593097@nixpkgs.nixlore.dev>
In-Reply-To: <214959@nixpkgs.nixlore.dev>
References: <214959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214959#pullrequestreview-1285593097
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ``python311Packages.splinter`` was broken before this PR --> https://hydra.nixos.org/build/207486432 (looks like it is caused by ``python3.11-zope-testbrowser`` being broken.
