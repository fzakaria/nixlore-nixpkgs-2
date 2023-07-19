From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.gatsby-cli: disable telemetry
Date: Wed, 19 Jul 2023 23:07:42 +0000
Message-ID: <176572.c1642877720@nixpkgs.nixlore.dev>
In-Reply-To: <176572@nixpkgs.nixlore.dev>
References: <176572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176572#issuecomment-1642877720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding new packages to `nodePackages` is highly discouraged because of its size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.
