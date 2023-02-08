From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.defaultPkgConfigPackages: Test `meta.pkgConfigModules`
Date: Wed, 08 Feb 2023 20:06:23 +0000
Message-ID: <215198.c1423174698@nixpkgs.nixlore.dev>
In-Reply-To: <215198@nixpkgs.nixlore.dev>
References: <215198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215198#issuecomment-1423174698
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can warn about anything at all in packages. It's a problem with aliases too; we can't deprecate those nicely.
One solution is to fix all of them. All is about 200 modules.
