From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Fri, 13 May 2022 18:40:01 +0000
Message-ID: <172451.c1126342183@nixpkgs.nixlore.dev>
In-Reply-To: <172451@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#issuecomment-1126342183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, option 1 is terrible but option 3 is superior for the following reason: it explicitly lists what we are pulling in for the same reason that we don’t just pass `pkgs` but list what else is needed. It’s closer to the principle of least surprise.

You can't compare pkgs and lib like this. We don't pass in pkgs to easily override/change/switch a package without merging the entire pkgs again and to enable cross-compilation. We don't need to do this or something similar with lib.
