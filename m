From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 12:25:35 +0000
Message-ID: <155669.c1017444924@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1017444924
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse overlays can be used for many package options, but probably not for all of them. package options are quite useful in container situations where you want one version of the package in a container and another outside of it without the overhead of instantiating nixpkgs multiple times, for example.

I completely agree. And even in the scenario where overlays can be used it can still be desirable to include a `package` option. But let's not lose this opportunity to include some documentation which may teach users something valuable... right?
