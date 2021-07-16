From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 16 Jul 2021 09:57:08 +0000
Message-ID: <129606.c881327182@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881327182
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's an odd one to be sure. Seems like the binaries produced by the writer are killed with SIGKILL upon startup on macOS for some reason I haven't been able to pinpoint yet. I guess we can remove the darwin job from mergeable if you want, but please do not mark it as broken.

No problem.

Are you thinking that this is something that is only failing on Hydra, but works normally if you run it yourself?
