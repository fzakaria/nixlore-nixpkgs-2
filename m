From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] perlPackages.LWP: 6.49 -> 6.67
Date: Fri, 22 Jul 2022 23:38:34 +0000
Message-ID: <182504.c1193006265@nixpkgs.nixlore.dev>
In-Reply-To: <182504@nixpkgs.nixlore.dev>
References: <182504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182504#issuecomment-1193006265
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks packages that expect `perlPackages.HTTPDaemon` to be propagated, like `perlPackages.SOAP`, `perlPackages.Tirex`, etc. Opening new PR with alternative fix for 22.05.
