From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 18:45:31 +0000
Message-ID: <160441.c1044996512@nixpkgs.nixlore.dev>
In-Reply-To: <160441@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#issuecomment-1044996512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 any idea how to deal with the `ffcv._libffcv` situation?

I think you want something similar to ``export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"`` in the prePhase where the error happens.
