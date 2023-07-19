From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.rust-analyzer-build-deps: fix path
Date: Wed, 19 Jul 2023 23:08:33 +0000
Message-ID: <226651.c1642878602@nixpkgs.nixlore.dev>
In-Reply-To: <226651@nixpkgs.nixlore.dev>
References: <226651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226651#issuecomment-1642878602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding new packages to `nodePackages` is highly discouraged because of its size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.
