From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.style-dictionary: init at v3.7.2
Date: Wed, 19 Jul 2023 23:08:40 +0000
Message-ID: <219834.c1642878758@nixpkgs.nixlore.dev>
In-Reply-To: <219834@nixpkgs.nixlore.dev>
References: <219834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219834#issuecomment-1642878758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding new packages to `nodePackages` is highly discouraged because of its size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.
