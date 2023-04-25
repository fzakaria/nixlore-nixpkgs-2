From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.hygen: init at 6.2.11
Date: Tue, 25 Apr 2023 11:20:59 +0000
Message-ID: <218286.c1521620884@nixpkgs.nixlore.dev>
In-Reply-To: <218286@nixpkgs.nixlore.dev>
References: <218286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218286#issuecomment-1521620884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preferred way to package nodejs programs is now to use `buildNpmPackage`, which is easier to use and does not rely on codegen.
