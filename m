From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC 2.9.3 has a bug in the dvc daemon patch
Date: Thu, 10 Mar 2022 05:21:00 +0000
Message-ID: <157998.c1063675815@nixpkgs.nixlore.dev>
In-Reply-To: <157998@nixpkgs.nixlore.dev>
References: <157998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157998#issuecomment-1063675815
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently dvc fails to build on master / unstable due to asyncssh being too modern for scmrepo - here's a flake I made resolving the issue + including this patch if anyone wants to carry it forward: https://gist.github.com/TheAncientGoat/0cc387f48b9a43906610174dfc9e7a1f
