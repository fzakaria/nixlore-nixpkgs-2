From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.typeguard: 2.13.30 -> 4.0.0
Date: Fri, 07 Jul 2023 09:30:03 +0000
Message-ID: <241118.c1625129873@nixpkgs.nixlore.dev>
In-Reply-To: <241118@nixpkgs.nixlore.dev>
References: <241118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241118#issuecomment-1625129873
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note: `stack-data` (which is a dependency of e.g. `ipython`)  does neither support v3 nor v4 of `typeguard` 
https://github.com/alexmojaki/stack_data/issues/50
Due to this, all subsequent packages of `ipython` fail
