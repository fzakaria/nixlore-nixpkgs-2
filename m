From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Thu, 23 Dec 2021 07:07:39 +0000
Message-ID: <93883.c1000091389@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-1000091389
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo I see where you're coming from. It was so long ago now, but I think the order preference was CRAN, BioC, then git for the case of cross-listed packages. This issue would already be occurring with many packages appearing both on CRAN and in BioC. 

I think it is probably preferable to append the git packages to the rPackages tree, perhaps with a e.g. `.gitPackages` subtree. Nice to keep everything in one place in my opinion. Its tough to know at this moment the scale of non CRAN non BioC packages that people would want though, if it's 5 then maybe a nix file per package is fine, but if there are hundreds maybe not. What do you think?
