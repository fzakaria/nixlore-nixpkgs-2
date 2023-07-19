From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.hyextract: init at 0.3.2
Date: Wed, 19 Jul 2023 23:06:09 +0000
Message-ID: <130995.c1642876569@nixpkgs.nixlore.dev>
In-Reply-To: <130995@nixpkgs.nixlore.dev>
References: <130995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130995#issuecomment-1642876569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding new packages to nodePackages is highly discouraged because of it's size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.
