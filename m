From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.25.76 -> 1.27.38
Date: Tue, 20 Dec 2022 21:52:53 +0000
Message-ID: <205384.c1360371515@nixpkgs.nixlore.dev>
In-Reply-To: <205384@nixpkgs.nixlore.dev>
References: <205384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205384#issuecomment-1360371515
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the compilation of a large part of the packages that depend on these upgrades (**against master branch**) on linux-x86_64, everything pass except:

* checkov (already failing on Hydra)
* tts (already failing on Hydra)
* python310Packages.elegy (a build dependency is failing on Hydra: poetry)
* python310Packages.rlax (a build dependency is failing on Hydra: hydrax)
