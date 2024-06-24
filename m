From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Replace package without rebuilding world
Date: Mon, 24 Jun 2024 08:45:46 +0000
Message-ID: <132749.c2185946672@nixpkgs.nixlore.dev>
In-Reply-To: <132749@nixpkgs.nixlore.dev>
References: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749#issuecomment-2185946672
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be done by somehow using `replaceDependency` on the NixOS system result (instead of on individual packages)?

Edit: Ah, that's what [`system.replaceRuntimeDependencies`](https://search.nixos.org/options?query=system.replaceRuntimeDependencies) does!
