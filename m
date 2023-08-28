From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bililiverecorder: init at 2.6.3
Date: Mon, 28 Aug 2023 15:26:00 +0000
Message-ID: <250557.c1695897321@nixpkgs.nixlore.dev>
In-Reply-To: <250557@nixpkgs.nixlore.dev>
References: <250557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250557#issuecomment-1695897321
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not super familiar with dotnet, it would be nice if we can build it from souce with something like `buildDotnetModule`, but this is fine

The package is built using the GitVersion library. And this library needs a full git history to get some build information. Previous I attempts to build package using `buildDotnetModule`, but they all failed. I can only use `mkDerivation` to create this Drv.
