From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: use buildGoModule
Date: Wed, 04 Jan 2023 08:03:26 +0000
Message-ID: <208980.c1370591951@nixpkgs.nixlore.dev>
In-Reply-To: <208980@nixpkgs.nixlore.dev>
References: <208980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208980#issuecomment-1370591951
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is buildGoPackage being deprecated?

Negative. 
I'm helping to migrate from `buildGoPackage` to `buildGoModule`. There are only 80+ packages built with `buildGoPackage`. Most of them are legacy pacakges(unmaintained or abandoned).

> Phylactery does not and will not use any third party module, so `buildGoModule` is unnecessary.

I suggest upstream to adopt Go Modules, even if there are no third-party dependencies. GOPATH mode will be removed eventually.

I will close this PR if you insist on keeping it as-is. :)
