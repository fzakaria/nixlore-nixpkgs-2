From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pydantic-core: init at 2.1.3
Date: Mon, 10 Jul 2023 00:26:14 +0000
Message-ID: <242543.rc1257585254@nixpkgs.nixlore.dev>
In-Reply-To: <242543.rc1257566245@nixpkgs.nixlore.dev>
References: <242543@nixpkgs.nixlore.dev> <242543.rc1257566245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242543#discussion_r1257585254
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix

I thin we can: https://github.com/pydantic/pydantic-core/pull/728

How much do we need to care about PyPy `3.{7,8}`?

The lower bound on `4.6.0` was just introduced recently, too. But unfortunately [without any context](https://github.com/pydantic/pydantic-core/pull/716).
