From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.rtlcss: use buildNpmPackage
Date: Wed, 30 Aug 2023 20:33:32 +0000
Message-ID: <252265.c1699800119@nixpkgs.nixlore.dev>
In-Reply-To: <252265@nixpkgs.nixlore.dev>
References: <252265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252265#issuecomment-1699800119
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any reason why not to keep it in nodePackages?

nodePackages is unmaintainable. A change for one package can and usually will cause merge conflicts for other PRs. It's massive size means autogeneration can take hours. See #229475.
