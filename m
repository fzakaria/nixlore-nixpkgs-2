From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: actually remove nativeOnly packages
Date: Fri, 04 Mar 2022 23:44:35 +0000
Message-ID: <162828.c1059608309@nixpkgs.nixlore.dev>
In-Reply-To: <162828@nixpkgs.nixlore.dev>
References: <162828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162828#issuecomment-1059608309
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [fae8603](https://github.com/NixOS/nixpkgs/commit/fae860361ee35e1e7cefa6c93857ce2fc3cc3500) missed an important if statement which
> guarded all of these behind nativeOnly

It was largely intentional, in generally this just causes more libraries to be available in `/usr/lib` and the other linked directories. Do you have an example game where the regression can be shown?
