From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.showdown: init at 2.1.0
Date: Wed, 19 Jul 2023 23:08:57 +0000
Message-ID: <196453.c1642879157@nixpkgs.nixlore.dev>
In-Reply-To: <196453@nixpkgs.nixlore.dev>
References: <196453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196453#issuecomment-1642879157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding new packages to `nodePackages` is highly discouraged because of its size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.
