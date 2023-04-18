From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.diff2html-cli: init at 5.2.9
Date: Tue, 18 Apr 2023 22:41:29 +0000
Message-ID: <226095.c1513874543@nixpkgs.nixlore.dev>
In-Reply-To: <226095@nixpkgs.nixlore.dev>
References: <226095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226095#issuecomment-1513874543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI The preferred way to package nodejs programs is now to use `buildNpmPackage`, which is easier to use and does not rely on codegen.
